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
  "taffish:entryBasis": "Release v2.0.1-r1 exposes the taf-dorado launcher and the Dorado 2.0.1 command menu. Ten commands in the pinned C++ dispatcher match the ten executable help pages. This inventory describes those commands, their input routes and the wrapper's own queries.",
  "taffish:app": {
    "repository": "https://github.com/taffish/dorado",
    "name": "dorado",
    "version": "2.0.1-r1",
    "command": "taf-dorado"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Dorado package help",
      "doc": "Read the TAFFISH usage notes with --help or -h. Choose the Dorado subcommand for the task. The wrapper also accepts -- --help for the default native menu.",
      "baseCommand": [
        "taf-dorado",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-menu",
            "#native-menu",
            "#native-version",
            "#native-libraries",
            "#native-licences",
            "#aligner-help",
            "#basecaller-help",
            "#correct-help",
            "#demux-help",
            "#download-help",
            "#duplex-help",
            "#polish-help",
            "#smallvar-help",
            "#summary-help",
            "#trim-help",
            "#basecaller-stdout",
            "#basecaller-directory-output",
            "#duplex-stdout",
            "#duplex-directory-output",
            "#basespace-stdout",
            "#basespace-directory",
            "#align-stdout",
            "#align-directory",
            "#align-stdin",
            "#summary-named",
            "#summary-stdin",
            "#trim-named",
            "#trim-stdin",
            "#demultiplex",
            "#models-list",
            "#models-list-yaml",
            "#models-list-structured",
            "#download-models",
            "#models-cache",
            "#correct-reads",
            "#polish-stdout",
            "#polish-directory",
            "#smallvar-stdout",
            "#smallvar-directory"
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
            "label": "Dorado package help",
            "doc": "Read the TAFFISH usage notes with --help or -h. Choose the Dorado subcommand for the task. The wrapper also accepts -- --help for the default native menu.",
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
                "doc": "Read the TAFFISH usage notes with --help or -h. Choose the Dorado subcommand for the task. The wrapper also accepts -- --help for the default native menu.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source/package/docs/help.md"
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
      "label": "Package version",
      "doc": "Read the exact TAFFISH packaging revision.",
      "baseCommand": [
        "taf-dorado",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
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
            "label": "Package version",
            "doc": "Read the exact TAFFISH packaging revision.",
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
                "doc": "Read the exact TAFFISH packaging revision.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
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
      "id": "#compile-menu",
      "class": "CommandLineTool",
      "label": "Compile the native menu invocation",
      "doc": "Inspect the wrapper's backend command for the Dorado menu.",
      "baseCommand": [
        "taf-dorado",
        "--compile",
        "dorado",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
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
            "label": "Compile the native menu invocation",
            "doc": "Inspect the wrapper's backend command for the Dorado menu.",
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
                "doc": "Inspect the wrapper's backend command for the Dorado menu.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/host-01/result.json"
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
      "id": "#native-menu",
      "class": "CommandLineTool",
      "label": "Native command menu",
      "doc": "Read native command menu from the fixed native executable. No subcommand, -h and --help show this menu.",
      "baseCommand": [
        "taf-dorado",
        "dorado"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/menu/stdout"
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
            "label": "Native command menu",
            "doc": "Read native command menu from the fixed native executable. No subcommand, -h and --help show this menu.",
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
                "doc": "Read native command menu from the fixed native executable. No subcommand, -h and --help show this menu.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/menu/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/menu/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/menu/stdout"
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
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Native build version",
      "doc": "Read native build version from the fixed native executable. The short spelling is -v.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/version/stdout"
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
            "label": "Native build version",
            "doc": "Read native build version from the fixed native executable. The short spelling is -v.",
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
                "doc": "Read native build version from the fixed native executable. The short spelling is -v.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/version/stdout"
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
      "id": "#native-libraries",
      "class": "CommandLineTool",
      "label": "Native component versions",
      "doc": "Read native component versions from the fixed native executable. The native spelling is -vv.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "-vv"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/verbose-version/stdout"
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
            "label": "Native component versions",
            "doc": "Read native component versions from the fixed native executable. The native spelling is -vv.",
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
                "doc": "Read native component versions from the fixed native executable. The native spelling is -vv.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/verbose-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/verbose-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/verbose-version/stdout"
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
      "id": "#native-licences",
      "class": "CommandLineTool",
      "label": "Included third-party licences",
      "doc": "Read included third-party licences from the fixed native executable. -l, --licences and --licenses print the same notice.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "--licences"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/licenses/native-argv.json"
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
            "label": "Included third-party licences",
            "doc": "Read included third-party licences from the fixed native executable. -l, --licences and --licenses print the same notice.",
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
                "doc": "Read included third-party licences from the fixed native executable. -l, --licences and --licenses print the same notice.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/licenses/native-argv.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/licenses/native-argv.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/licenses/native-argv.json"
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
      "id": "#aligner-help",
      "class": "CommandLineTool",
      "label": "aligner options",
      "doc": "Read the release-specific aligner positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "aligner",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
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
            "label": "aligner options",
            "doc": "Read the release-specific aligner positional and optional arguments.",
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
                "doc": "Read the release-specific aligner positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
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
      "id": "#basecaller-help",
      "class": "CommandLineTool",
      "label": "basecaller options",
      "doc": "Read the release-specific basecaller positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "basecaller",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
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
            "label": "basecaller options",
            "doc": "Read the release-specific basecaller positional and optional arguments.",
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
                "doc": "Read the release-specific basecaller positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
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
      "id": "#correct-help",
      "class": "CommandLineTool",
      "label": "correct options",
      "doc": "Read the release-specific correct positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "correct",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout"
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
            "label": "correct options",
            "doc": "Read the release-specific correct positional and optional arguments.",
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
                "doc": "Read the release-specific correct positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout"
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
      "id": "#demux-help",
      "class": "CommandLineTool",
      "label": "demux options",
      "doc": "Read the release-specific demux positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "demux",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout"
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
            "label": "demux options",
            "doc": "Read the release-specific demux positional and optional arguments.",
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
                "doc": "Read the release-specific demux positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout"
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
      "label": "download options",
      "doc": "Read the release-specific download positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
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
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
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
            "label": "download options",
            "doc": "Read the release-specific download positional and optional arguments.",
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
                "doc": "Read the release-specific download positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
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
      "id": "#duplex-help",
      "class": "CommandLineTool",
      "label": "duplex options",
      "doc": "Read the release-specific duplex positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "duplex",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
            "label": "duplex options",
            "doc": "Read the release-specific duplex positional and optional arguments.",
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
                "doc": "Read the release-specific duplex positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
      "id": "#polish-help",
      "class": "CommandLineTool",
      "label": "polish options",
      "doc": "Read the release-specific polish positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "polish",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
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
            "label": "polish options",
            "doc": "Read the release-specific polish positional and optional arguments.",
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
                "doc": "Read the release-specific polish positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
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
      "id": "#smallvar-help",
      "class": "CommandLineTool",
      "label": "smallvar options",
      "doc": "Read the release-specific smallvar positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "smallvar",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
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
            "label": "smallvar options",
            "doc": "Read the release-specific smallvar positional and optional arguments.",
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
                "doc": "Read the release-specific smallvar positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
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
      "id": "#summary-help",
      "class": "CommandLineTool",
      "label": "summary options",
      "doc": "Read the release-specific summary positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "summary",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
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
            "label": "summary options",
            "doc": "Read the release-specific summary positional and optional arguments.",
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
                "doc": "Read the release-specific summary positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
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
      "id": "#trim-help",
      "class": "CommandLineTool",
      "label": "trim options",
      "doc": "Read the release-specific trim positional and optional arguments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "trim",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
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
            "label": "trim options",
            "doc": "Read the release-specific trim positional and optional arguments.",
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
                "doc": "Read the release-specific trim positional and optional arguments.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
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
      "id": "#basecaller-stdout",
      "class": "CommandLineTool",
      "label": "Simplex basecalling to stdout",
      "doc": "Convert POD5 signal to basecalled reads. Select a model by chemistry and accuracy, or supply a complete local model directory. The packaged image contains the executable; prepare the required models for offline use.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "basecaller"
      ],
      "inputs": [
        {
          "id": "model_selector",
          "label": "Model selector",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a chemistry-matched basecaller model.\nValue: An accuracy selector, optionally with a version, such as fast@v5.2.0.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"fast@v5.2.0\"."
        },
        {
          "id": "model_directory",
          "label": "Prepared basecaller model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a specific, locally available simplex model.\nValue: The complete model directory with its registered name, configuration and weights.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\"."
        },
        {
          "id": "reads_file",
          "label": "POD5 file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: POD5 for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"signal.pod5\"."
        },
        {
          "id": "reads_directory",
          "label": "POD5 directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more POD5 files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"pod5s\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "resume_from",
          "label": "Previously completed calls",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--resume-from",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Skip read identifiers already present in a completed part of an earlier call set.\nValue: An HTS file with complete read records from a previous run.\nIf omitted: Start a new call set from the selected raw inputs.\nConditions: Keep the previous output separately. This option reads the completed records.\nExample: Use \"previous.bam\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume-from"
          }
        },
        {
          "id": "disable_read_splitting",
          "label": "Keep original read boundaries",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--disable-read-splitting"
          },
          "doc": "Purpose: Turn off splitting of detected multi-part reads during basecalling.\nValue: Enable the switch without a following value.\nIf omitted: Dorado enables its normal read-splitting logic.\nConditions: Applies during simplex basecalling.\nExample: Enable --disable-read-splitting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-read-splitting"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_moves",
          "label": "Basecalling move table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--emit-moves"
          },
          "doc": "Purpose: Add the mv tag describing basecaller moves to eligible HTS records.\nValue: Enable the switch without a following value.\nIf omitted: Leave the move table out of the output.\nConditions: Use an output format that retains record tags for later analyses that require move information.\nExample: Enable --emit-moves.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-moves"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "reference",
          "label": "Alignment reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map called reads to the supplied reference during calling.\nValue: A reference sequence file or a compatible minimap index for an applicable output mode.\nIf omitted: Leave reads unaligned.\nConditions: For reference-based CRAM use a FASTA reference. Keep a matching reference accessible when reading the output.\nExample: Use \"reference.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference"
          },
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
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "modified_bases",
          "label": "Modified-base codes",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--modified-bases",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Request supported modification calls along with the ordinary base calls.\nValue: One release-supported modification code per list element, passed as separate native words.\nIf omitted: Apply no additional code selection. A model selector may already specify modification models.\nConditions: Use codes compatible with the chosen simplex model and chemistry. Use tag-preserving output and one modification selection method.\nExample: Use [\"5mC_5hmC\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases"
          }
        },
        {
          "id": "modified_bases_models",
          "label": "Modified-base model names",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--modified-bases-models",
            "valueFrom": "$(tf_csv_word_v1(self))"
          },
          "doc": "Purpose: Select explicit modification models to accompany the primary model.\nValue: An ordered list of compatible model names joined into a single comma-delimited argument. Individual names may not contain commas.\nIf omitted: Use the models implied by the primary selection, if any.\nConditions: Use one selection method with HTS output. A direct CLI can also use model paths visible to the container. This name-based field does not stage those directories.\nExample: Use [\"dna_r10.4.1_e8.2_400bps_hac@v5.2.0_5mC_5hmC@v2\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-models"
          }
        },
        {
          "id": "modified_bases_threshold",
          "label": "Modification probability cutoff",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--modified-bases-threshold"
          },
          "doc": "Purpose: Set the emission threshold for modification probabilities in an all-context model.\nValue: A probability from 0 through 1 inclusive.\nIf omitted: Use the modification caller's release configuration.\nConditions: Applies when modification calling is active. Values outside the interval are rejected.\nExample: Use 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-threshold"
          }
        },
        {
          "id": "modified_bases_batchsize",
          "label": "Modification-model batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--modified-bases-batchsize"
          },
          "doc": "Purpose: Set the number of items processed together by the modification model.\nValue: A positive integer batch size suitable for the selected model and device.\nIf omitted: Use the modification caller's batch configuration.\nConditions: Applies when a matching modification model is active. The available memory limits practical sizes.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-batchsize"
          }
        },
        {
          "id": "kit_name",
          "label": "Barcoding kit",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--kit-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the barcoding arrangement used to classify reads.\nValue: A kit identifier from this release's help or the registered name of a supplied custom arrangement.\nIf omitted: Simplex basecalling leaves barcode classification disabled. Demultiplexing requires a kit or its existing-label mode.\nConditions: The selected kit must match the input library or the supplied arrangement.\nExample: Use \"SQK-NBD114-24\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--kit-name"
          }
        },
        {
          "id": "sample_sheet",
          "label": "Sample sheet",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 46,
            "prefix": "--sample-sheet",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign sample labels and restrict the barcode combinations from the selected run.\nValue: A Dorado-compatible CSV sample sheet with matching run and barcode information.\nIf omitted: Keep the ordinary barcode labels and eligibility.\nConditions: Use with barcode classification. The native demux help limits this option to classification mode.\nExample: Use \"samples.csv\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-sheet"
          }
        },
        {
          "id": "barcode_both_ends",
          "label": "Require both barcoded ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--barcode-both-ends"
          },
          "doc": "Purpose: Require the barcode classification evidence at both ends of eligible reads.\nValue: Enable the switch without a following value.\nIf omitted: Use the default barcode classification criterion.\nConditions: Relevant to double-ended barcoding kits when classification is active.\nExample: Enable --barcode-both-ends.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-both-ends"
          }
        },
        {
          "id": "barcode_arrangement",
          "label": "Barcode arrangement",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 48,
            "prefix": "--barcode-arrangement",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the arrangement definition for the named custom kit.\nValue: A Dorado barcode-arrangement TOML file.\nIf omitted: Use the built-in arrangement for the selected kit.\nConditions: Specify the matching kit name. Any custom sequence file must agree with this definition.\nExample: Use \"arrangement.toml\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-arrangement"
          }
        },
        {
          "id": "barcode_sequences",
          "label": "Barcode sequence file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 49,
            "prefix": "--barcode-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the predefined barcode records referenced by a custom kit arrangement.\nValue: A local FASTA file of barcode records named by the arrangement.\nIf omitted: Use the known barcode records available to this release.\nConditions: During simplex basecalling the release requires both the kit name and a custom arrangement for this file.\nExample: Use \"barcodes.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-sequences"
          }
        },
        {
          "id": "primer_sequences",
          "label": "Primer set file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select an existing set of primer records for the trimming stage.\nValue: A prepared FASTA file in Dorado's primer format.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: For the built-in 10X_Genomics set use the separate text selection. Either choice contributes one --primer-sequences value.\nExample: Use \"primers.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        },
        {
          "id": "no_trim",
          "label": "Keep untrimmed sequence",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--no-trim"
          },
          "doc": "Purpose: Keep barcodes and other sequence ends that this task would otherwise remove.\nValue: Enable the switch without a following value.\nIf omitted: Apply the selected command's ordinary trimming behavior.\nConditions: Simplex basecalling accepts one of this switch and --trim. RNA adapter handling follows the native RNA path.\nExample: Enable --no-trim.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-trim"
          }
        },
        {
          "id": "trim",
          "label": "Trimming mode",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--trim",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which detected ends to trim during simplex basecalling.\nValue: Use all for adapters, primers and barcodes, adapters for adapter-only trimming, or none to retain the ends.\nIf omitted: The usual setting trims all detected classes.\nConditions: Use one method to set trimming. The advertised choices apply to DNA. RNA adapter processing follows its own native behavior.\nExample: Use \"adapters\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim"
          }
        },
        {
          "id": "estimate_poly_a",
          "label": "Estimate tail length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--estimate-poly-a"
          },
          "doc": "Purpose: Estimate poly(A) or poly(T) tail length and retain applicable annotations.\nValue: Enable the switch without a following value.\nIf omitted: Do not request this tail-length estimate.\nConditions: Intended for suitable cDNA or direct RNA runs. Interpret the corresponding tags for the selected release and model.\nExample: Enable --estimate-poly-a.",
          "taffish:cli": {
            "origin": "local",
            "long": "--estimate-poly-a"
          }
        },
        {
          "id": "poly_a_config",
          "label": "Tail estimation settings",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 54,
            "prefix": "--poly-a-config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alternate settings for the tail-length estimator.\nValue: A prepared Dorado configuration file for poly(A) estimation.\nIf omitted: Use the built-in estimator settings when estimation is enabled.\nConditions: This settings file affects a run that enables tail estimation.\nExample: Use \"tail-config.toml\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly-a-config"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "primer_set",
          "label": "Built-in primer set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a primer set supplied by this release.\nValue: The published built-in name is 10X_Genomics.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: Choose this name or supply a staged custom primer FASTA.\nExample: Use \"10X_Genomics\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequencing_summary",
          "type": [
            "null",
            "File"
          ],
          "label": "Sequencing summary",
          "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
          "outputBinding": {
            "glob": "sequencing_summary.txt"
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
          "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --output-dir."
        ],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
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
                "input": "model_selector"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-model-selector-model-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_selector"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "require-model-selector-or-model-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_selector"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-primer-sequences-primer-set",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_sequences"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_set"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "requires-bed-file-reference",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "doc": "The native caller requires an alignment reference when requesting BED overlap tags.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bed_file"
              }
            }
          },
          {
            "key": "exclusive-modified-bases-modified-bases-models",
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-no-trim-trim",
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
                          "input": "no_trim"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_trim"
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
                          "input": "trim"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "trim"
                        },
                        "value": ""
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller accepts one trimming policy at a time.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "requires-barcode-sequences-barcode-arrangement",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "barcode_arrangement"
              }
            },
            "doc": "Custom barcode sequences require a custom arrangement.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_sequences"
              }
            }
          },
          {
            "key": "requires-barcode-arrangement-kit-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "kit_name"
              }
            },
            "doc": "Select the kit for the custom arrangement.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_arrangement"
              }
            }
          },
          {
            "key": "requires-barcode-sequences-kit-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "kit_name"
              }
            },
            "doc": "Custom barcode sequences require the selected kit.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_sequences"
              }
            }
          },
          {
            "key": "exclusive-emit-fastq-modified-bases",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller cannot write modification annotations to FASTQ.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-modified-bases-models",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller cannot write modification annotations to FASTQ.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "threshold-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 0
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "threshold-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 1
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "trim-policy",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": ""
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "none"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "adapters"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "all"
                }
              ]
            },
            "doc": "Use a trimming policy recognized by this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim"
              }
            }
          },
          {
            "key": "known-built-in-primer",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "primer_set"
              },
              "value": "10X_Genomics"
            },
            "doc": "Choose the documented built-in primer set or use the custom FASTA input.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "primer_set"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "prepared",
            "label": "Call with a prepared model",
            "doc": "Read one compatible POD5 file using a complete release model. Compare the FASTQ identifier, sequence and quality with the original acquisition record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one compatible POD5 file using a complete release model. Compare the FASTQ identifier, sequence and quality with the original acquisition record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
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
                "key": "aligned",
                "doc": "Record alignments and interval overlap tags in BAM. The BED and reference must use the same contig names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-regions.bed"
                    }
                  }
                ]
              },
              {
                "key": "retain-moves",
                "doc": "Limit the call set to the listed read and retain the move table in SAM. Disabling splitting and trimming preserves the input read boundaries for comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "read_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "max_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "disable_read_splitting"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_trim"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_moves"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 16
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-prepared",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                },
                "doc": "Select the prepared local model directory for this use.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "selected",
            "label": "Select a model for a POD5 directory",
            "doc": "Resolve fast@v5.2.0 in a prepared local cache, then read POD5 recursively. One complete read in the release fixture produced 4,855 bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Resolve fast@v5.2.0 in a prepared local cache, then read POD5 recursively. One complete read in the release fixture produced 4,855 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "fast@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-selected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_selector"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads_directory"
                      }
                    }
                  ]
                },
                "doc": "Supply a selector and a directory of signal files for this use.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "barcoded",
            "label": "Call reads and classify barcodes",
            "doc": "Select the kit recorded for the input run. Read labels and scores from records or the optional summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the kit recorded for the input run. Read labels and scores from records or the optional summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "SQK-NBD114-24"
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom-arrangement",
                "doc": "Use the matching published custom kit definition and its barcode FASTA. Inspect the output HTS barcode metadata, including unclassified reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "CUSTOM-SQK-RPB004"
                  },
                  {
                    "ref": {
                      "input": "barcode_arrangement"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode-layout.toml"
                    }
                  },
                  {
                    "ref": {
                      "input": "barcode_sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "barcode-set.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-barcoded",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "kit_name"
                  }
                },
                "doc": "Choose the kit for barcode classification.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "modified",
            "label": "Write modified-base annotations",
            "doc": "Use compatible configured simplex and modification models. BAM preserves the per-read modification annotations.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "max_reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible configured simplex and modification models. BAM preserves the per-read modification annotations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "hac@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "modified_bases"
                    },
                    "value": [
                      "5mC_5hmC"
                    ]
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "modified_bases_batchsize"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "modified_bases_threshold"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "max_reads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-modified",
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
                            "input": "modified_bases"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "modified_bases"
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
                            "input": "modified_bases_models"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "modified_bases_models"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Select the modification codes or explicit modification models illustrated here.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "resume",
            "label": "Resume a call set",
            "doc": "Use an HTS file from a compatible earlier basecaller invocation to skip fully written reads. Inspect the output records and log.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "resume_from"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an HTS file from a compatible earlier basecaller invocation to skip fully written reads. Inspect the output records and log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "resume_from"
                    },
                    "value": {
                      "class": "File",
                      "location": "previous-calls.bam"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-resume",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "resume_from"
                  }
                },
                "doc": "Select the previous call file for resuming.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "summary-table",
            "label": "Sequencing summary",
            "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "emit_summary"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "emit_summary"
                  },
                  "value": true
                }
              ]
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
      "id": "#basecaller-directory-output",
      "class": "CommandLineTool",
      "label": "Simplex basecalling to a directory",
      "doc": "Convert POD5 signal to basecalled reads. Select a model by chemistry and accuracy, or supply a complete local model directory. The packaged image contains the executable; prepare the required models for offline use.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "basecaller"
      ],
      "inputs": [
        {
          "id": "model_selector",
          "label": "Model selector",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a chemistry-matched basecaller model.\nValue: An accuracy selector, optionally with a version, such as fast@v5.2.0.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"fast@v5.2.0\"."
        },
        {
          "id": "model_directory",
          "label": "Prepared basecaller model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a specific, locally available simplex model.\nValue: The complete model directory with its registered name, configuration and weights.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\"."
        },
        {
          "id": "reads_file",
          "label": "POD5 file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: POD5 for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"signal.pod5\"."
        },
        {
          "id": "reads_directory",
          "label": "POD5 directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more POD5 files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"pod5s\"."
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "disable_read_splitting",
          "label": "Keep original read boundaries",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--disable-read-splitting"
          },
          "doc": "Purpose: Turn off splitting of detected multi-part reads during basecalling.\nValue: Enable the switch without a following value.\nIf omitted: Dorado enables its normal read-splitting logic.\nConditions: Applies during simplex basecalling.\nExample: Enable --disable-read-splitting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-read-splitting"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_moves",
          "label": "Basecalling move table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--emit-moves"
          },
          "doc": "Purpose: Add the mv tag describing basecaller moves to eligible HTS records.\nValue: Enable the switch without a following value.\nIf omitted: Leave the move table out of the output.\nConditions: Use an output format that retains record tags for later analyses that require move information.\nExample: Enable --emit-moves.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-moves"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "reference",
          "label": "Alignment reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map called reads to the supplied reference during calling.\nValue: A reference sequence file or a compatible minimap index for an applicable output mode.\nIf omitted: Leave reads unaligned.\nConditions: For reference-based CRAM use a FASTA reference. Keep a matching reference accessible when reading the output.\nExample: Use \"reference.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference"
          },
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
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "modified_bases",
          "label": "Modified-base codes",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--modified-bases",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Request supported modification calls along with the ordinary base calls.\nValue: One release-supported modification code per list element, passed as separate native words.\nIf omitted: Apply no additional code selection. A model selector may already specify modification models.\nConditions: Use codes compatible with the chosen simplex model and chemistry. Use tag-preserving output and one modification selection method.\nExample: Use [\"5mC_5hmC\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases"
          }
        },
        {
          "id": "modified_bases_models",
          "label": "Modified-base model names",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--modified-bases-models",
            "valueFrom": "$(tf_csv_word_v1(self))"
          },
          "doc": "Purpose: Select explicit modification models to accompany the primary model.\nValue: An ordered list of compatible model names joined into a single comma-delimited argument. Individual names may not contain commas.\nIf omitted: Use the models implied by the primary selection, if any.\nConditions: Use one selection method with HTS output. A direct CLI can also use model paths visible to the container. This name-based field does not stage those directories.\nExample: Use [\"dna_r10.4.1_e8.2_400bps_hac@v5.2.0_5mC_5hmC@v2\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-models"
          }
        },
        {
          "id": "modified_bases_threshold",
          "label": "Modification probability cutoff",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--modified-bases-threshold"
          },
          "doc": "Purpose: Set the emission threshold for modification probabilities in an all-context model.\nValue: A probability from 0 through 1 inclusive.\nIf omitted: Use the modification caller's release configuration.\nConditions: Applies when modification calling is active. Values outside the interval are rejected.\nExample: Use 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-threshold"
          }
        },
        {
          "id": "modified_bases_batchsize",
          "label": "Modification-model batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--modified-bases-batchsize"
          },
          "doc": "Purpose: Set the number of items processed together by the modification model.\nValue: A positive integer batch size suitable for the selected model and device.\nIf omitted: Use the modification caller's batch configuration.\nConditions: Applies when a matching modification model is active. The available memory limits practical sizes.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-batchsize"
          }
        },
        {
          "id": "kit_name",
          "label": "Barcoding kit",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--kit-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the barcoding arrangement used to classify reads.\nValue: A kit identifier from this release's help or the registered name of a supplied custom arrangement.\nIf omitted: Simplex basecalling leaves barcode classification disabled. Demultiplexing requires a kit or its existing-label mode.\nConditions: The selected kit must match the input library or the supplied arrangement.\nExample: Use \"SQK-NBD114-24\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--kit-name"
          }
        },
        {
          "id": "sample_sheet",
          "label": "Sample sheet",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 46,
            "prefix": "--sample-sheet",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign sample labels and restrict the barcode combinations from the selected run.\nValue: A Dorado-compatible CSV sample sheet with matching run and barcode information.\nIf omitted: Keep the ordinary barcode labels and eligibility.\nConditions: Use with barcode classification. The native demux help limits this option to classification mode.\nExample: Use \"samples.csv\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-sheet"
          }
        },
        {
          "id": "barcode_both_ends",
          "label": "Require both barcoded ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--barcode-both-ends"
          },
          "doc": "Purpose: Require the barcode classification evidence at both ends of eligible reads.\nValue: Enable the switch without a following value.\nIf omitted: Use the default barcode classification criterion.\nConditions: Relevant to double-ended barcoding kits when classification is active.\nExample: Enable --barcode-both-ends.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-both-ends"
          }
        },
        {
          "id": "barcode_arrangement",
          "label": "Barcode arrangement",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 48,
            "prefix": "--barcode-arrangement",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the arrangement definition for the named custom kit.\nValue: A Dorado barcode-arrangement TOML file.\nIf omitted: Use the built-in arrangement for the selected kit.\nConditions: Specify the matching kit name. Any custom sequence file must agree with this definition.\nExample: Use \"arrangement.toml\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-arrangement"
          }
        },
        {
          "id": "barcode_sequences",
          "label": "Barcode sequence file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 49,
            "prefix": "--barcode-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the predefined barcode records referenced by a custom kit arrangement.\nValue: A local FASTA file of barcode records named by the arrangement.\nIf omitted: Use the known barcode records available to this release.\nConditions: During simplex basecalling the release requires both the kit name and a custom arrangement for this file.\nExample: Use \"barcodes.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-sequences"
          }
        },
        {
          "id": "primer_sequences",
          "label": "Primer set file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select an existing set of primer records for the trimming stage.\nValue: A prepared FASTA file in Dorado's primer format.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: For the built-in 10X_Genomics set use the separate text selection. Either choice contributes one --primer-sequences value.\nExample: Use \"primers.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        },
        {
          "id": "no_trim",
          "label": "Keep untrimmed sequence",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "--no-trim"
          },
          "doc": "Purpose: Keep barcodes and other sequence ends that this task would otherwise remove.\nValue: Enable the switch without a following value.\nIf omitted: Apply the selected command's ordinary trimming behavior.\nConditions: Simplex basecalling accepts one of this switch and --trim. RNA adapter handling follows the native RNA path.\nExample: Enable --no-trim.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-trim"
          }
        },
        {
          "id": "trim",
          "label": "Trimming mode",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "--trim",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which detected ends to trim during simplex basecalling.\nValue: Use all for adapters, primers and barcodes, adapters for adapter-only trimming, or none to retain the ends.\nIf omitted: The usual setting trims all detected classes.\nConditions: Use one method to set trimming. The advertised choices apply to DNA. RNA adapter processing follows its own native behavior.\nExample: Use \"adapters\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim"
          }
        },
        {
          "id": "estimate_poly_a",
          "label": "Estimate tail length",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--estimate-poly-a"
          },
          "doc": "Purpose: Estimate poly(A) or poly(T) tail length and retain applicable annotations.\nValue: Enable the switch without a following value.\nIf omitted: Do not request this tail-length estimate.\nConditions: Intended for suitable cDNA or direct RNA runs. Interpret the corresponding tags for the selected release and model.\nExample: Enable --estimate-poly-a.",
          "taffish:cli": {
            "origin": "local",
            "long": "--estimate-poly-a"
          }
        },
        {
          "id": "poly_a_config",
          "label": "Tail estimation settings",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 54,
            "prefix": "--poly-a-config",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read alternate settings for the tail-length estimator.\nValue: A prepared Dorado configuration file for poly(A) estimation.\nIf omitted: Use the built-in estimator settings when estimation is enabled.\nConditions: This settings file affects a run that enables tail estimation.\nExample: Use \"tail-config.toml\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--poly-a-config"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "primer_set",
          "label": "Built-in primer set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a primer set supplied by this release.\nValue: The published built-in name is 10X_Genomics.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: Choose this name or supply a staged custom primer FASTA.\nExample: Use \"10X_Genomics\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --resume-from."
        ],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout"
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
                "input": "model_selector"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-model-selector-model-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_selector"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "require-model-selector-or-model-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_selector"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-primer-sequences-primer-set",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_sequences"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_set"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "requires-bed-file-reference",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "doc": "The native caller requires an alignment reference when requesting BED overlap tags.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bed_file"
              }
            }
          },
          {
            "key": "exclusive-modified-bases-modified-bases-models",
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-no-trim-trim",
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
                          "input": "no_trim"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_trim"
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
                          "input": "trim"
                        }
                      },
                      {
                        "op": "ne",
                        "ref": {
                          "input": "trim"
                        },
                        "value": ""
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller accepts one trimming policy at a time.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "requires-barcode-sequences-barcode-arrangement",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "barcode_arrangement"
              }
            },
            "doc": "Custom barcode sequences require a custom arrangement.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_sequences"
              }
            }
          },
          {
            "key": "requires-barcode-arrangement-kit-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "kit_name"
              }
            },
            "doc": "Select the kit for the custom arrangement.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_arrangement"
              }
            }
          },
          {
            "key": "requires-barcode-sequences-kit-name",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "kit_name"
              }
            },
            "doc": "Custom barcode sequences require the selected kit.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "barcode_sequences"
              }
            }
          },
          {
            "key": "exclusive-emit-fastq-modified-bases",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller cannot write modification annotations to FASTQ.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-modified-bases-models",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Basecaller cannot write modification annotations to FASTQ.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "threshold-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 0
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "threshold-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 1
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "trim-policy",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": ""
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "none"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "adapters"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": "all"
                }
              ]
            },
            "doc": "Use a trimming policy recognized by this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "trim"
              }
            }
          },
          {
            "key": "known-built-in-primer",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "primer_set"
              },
              "value": "10X_Genomics"
            },
            "doc": "Choose the documented built-in primer set or use the custom FASTA input.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "primer_set"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "prepared",
            "label": "Call with a prepared model",
            "doc": "Read one compatible POD5 file using a complete release model. Compare the FASTQ identifier, sequence and quality with the original acquisition record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one compatible POD5 file using a complete release model. Compare the FASTQ identifier, sequence and quality with the original acquisition record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              },
              {
                "key": "aligned",
                "doc": "Record alignments and interval overlap tags in BAM. The BED and reference must use the same contig names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-regions.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              },
              {
                "key": "quality-bins",
                "doc": "Use the per-read mean quality threshold to partition a named FASTQ result. Read the quality column and read identifiers in the summary to interpret the pass or fail file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "min_qscore"
                    },
                    "value": 7
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "called"
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": "adapters"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-prepared",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                },
                "doc": "Select the prepared local model directory for this use.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "selected",
            "label": "Select a model for a POD5 directory",
            "doc": "Resolve fast@v5.2.0 in a prepared local cache, then read POD5 recursively. One complete read in the release fixture produced 4,855 bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "device"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Resolve fast@v5.2.0 in a prepared local cache, then read POD5 recursively. One complete read in the release fixture produced 4,855 bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "fast@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-selected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model_selector"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads_directory"
                      }
                    }
                  ]
                },
                "doc": "Supply a selector and a directory of signal files for this use.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "barcoded",
            "label": "Call reads and classify barcodes",
            "doc": "Select the kit recorded for the input run. Read labels and scores from records or the optional summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the kit recorded for the input run. Read labels and scores from records or the optional summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "SQK-NBD114-24"
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-barcoded",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "kit_name"
                  }
                },
                "doc": "Choose the kit for barcode classification.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "modified",
            "label": "Write modified-base annotations",
            "doc": "Use compatible configured simplex and modification models. BAM preserves the per-read modification annotations.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "disable_read_splitting"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_moves"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reference"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "trim"
              },
              {
                "input": "estimate_poly_a"
              },
              {
                "input": "poly_a_config"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible configured simplex and modification models. BAM preserves the per-read modification annotations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "hac@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "modified_bases"
                    },
                    "value": [
                      "5mC_5hmC"
                    ]
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "modified_bases_batchsize"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "modified_bases_threshold"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "max_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-modified",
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
                            "input": "modified_bases"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "modified_bases"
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
                            "input": "modified_bases_models"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "modified_bases_models"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Select the modification codes or explicit modification models illustrated here.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/basecaller/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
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
      "id": "#duplex-stdout",
      "class": "CommandLineTool",
      "label": "Signal-space duplex calling to stdout",
      "doc": "Call paired strands from POD5 signal using chemistry-matched simplex and stereo models. Native pairing can be automatic or use a supplied read-pair list.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "duplex"
      ],
      "inputs": [
        {
          "id": "model_selector",
          "label": "Model selector",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a chemistry-matched basecaller model.\nValue: An accuracy selector, optionally with a version, such as fast@v5.2.0.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"hac\"."
        },
        {
          "id": "model_directory",
          "label": "Prepared basecaller model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a specific, locally available simplex model.\nValue: The complete model directory with its registered name, configuration and weights.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\"."
        },
        {
          "id": "reads_file",
          "label": "POD5 file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: POD5 for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"signal.pod5\"."
        },
        {
          "id": "reads_directory",
          "label": "POD5 directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more POD5 files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"pod5s\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "pairs",
          "label": "Template and complement pairs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--pairs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the read ID pairs to use for duplex calling.\nValue: Plain text with one template ID, one space and one complement ID per line. Use the complete identifiers carried by the input.\nIf omitted: Signal-based pairing can be inferred. Basespace mode requires the pair file.\nConditions: Use the original paired read identifiers and terminate the final line. A listed pair alone does not guarantee a duplex record.\nExample: Use \"paired.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "reference",
          "label": "Alignment reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map called reads to the supplied reference during calling.\nValue: A reference sequence file or a compatible minimap index for an applicable output mode.\nIf omitted: Leave reads unaligned.\nConditions: For reference-based CRAM use a FASTA reference. Keep a matching reference accessible when reading the output.\nExample: Use \"reference.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference"
          },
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
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 36,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "modified_bases",
          "label": "Modified-base codes",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--modified-bases",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Request supported modification calls along with the ordinary base calls.\nValue: One release-supported modification code per list element, passed as separate native words.\nIf omitted: Apply no additional code selection. A model selector may already specify modification models.\nConditions: Use codes compatible with the chosen simplex model and chemistry. Use tag-preserving output and one modification selection method.\nExample: Use [\"5mC_5hmC\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases"
          }
        },
        {
          "id": "modified_bases_models",
          "label": "Modified-base model names",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--modified-bases-models",
            "valueFrom": "$(tf_csv_word_v1(self))"
          },
          "doc": "Purpose: Select explicit modification models to accompany the primary model.\nValue: An ordered list of compatible model names joined into a single comma-delimited argument. Individual names may not contain commas.\nIf omitted: Use the models implied by the primary selection, if any.\nConditions: Use one selection method with HTS output. A direct CLI can also use model paths visible to the container. This name-based field does not stage those directories.\nExample: Use [\"dna_r10.4.1_e8.2_400bps_hac@v5.2.0_5mC_5hmC@v2\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-models"
          }
        },
        {
          "id": "modified_bases_threshold",
          "label": "Modification probability cutoff",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--modified-bases-threshold"
          },
          "doc": "Purpose: Set the emission threshold for modification probabilities in an all-context model.\nValue: A probability from 0 through 1 inclusive.\nIf omitted: Use the modification caller's release configuration.\nConditions: Applies when modification calling is active. Values outside the interval are rejected.\nExample: Use 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-threshold"
          }
        },
        {
          "id": "modified_bases_batchsize",
          "label": "Modification-model batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--modified-bases-batchsize"
          },
          "doc": "Purpose: Set the number of items processed together by the modification model.\nValue: A positive integer batch size suitable for the selected model and device.\nIf omitted: Use the modification caller's batch configuration.\nConditions: Applies when a matching modification model is active. The available memory limits practical sizes.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-batchsize"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count used by the basespace processing path where applicable.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The release help displays 0. Signal-model inference is also controlled by the selected device and batch size.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --output-dir."
        ],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
                "input": "model_selector"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "pairs"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "reference"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "threads"
              },
              {
                "input": "batchsize"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-model-selector-model-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_selector"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-model-selector-or-model-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_selector"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "requires-bed-file-reference",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "doc": "The native caller requires an alignment reference when requesting BED overlap tags.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bed_file"
              }
            }
          },
          {
            "key": "exclusive-modified-bases-modified-bases-models",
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "threshold-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 0
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "threshold-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 1
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "exclusive-emit-fastq-modified-bases",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The native signal-space duplex pipeline rejects FASTQ when using modification models.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-modified-bases-models",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The native signal-space duplex pipeline rejects FASTQ when using modification models.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "signal-pairs",
            "label": "Call paired signal reads",
            "doc": "Use a compatible model cache and POD5 from the same run. Look for duplex records and inspect the duplex count in stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "pairs"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "reference"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a compatible model cache and POD5 from the same run. Look for duplex records and inspect the duplex count in stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "sup"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 8
                  }
                ]
              },
              {
                "key": "provided-pairs",
                "doc": "Use complete IDs from two strands present in the signal inputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "sup"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-pairs.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read BAM by default, or the selected FASTQ, SAM or CRAM stream, from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#duplex-directory-output",
      "class": "CommandLineTool",
      "label": "Signal-space duplex calling to a directory",
      "doc": "Call paired strands from POD5 signal using chemistry-matched simplex and stereo models. Native pairing can be automatic or use a supplied read-pair list.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "duplex"
      ],
      "inputs": [
        {
          "id": "model_selector",
          "label": "Model selector",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a chemistry-matched basecaller model.\nValue: An accuracy selector, optionally with a version, such as fast@v5.2.0.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"hac\"."
        },
        {
          "id": "model_directory",
          "label": "Prepared basecaller model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use a specific, locally available simplex model.\nValue: The complete model directory with its registered name, configuration and weights.\nIf omitted: Select the other documented representation at this position.\nConditions: Use one model argument. Signal-space duplex additionally requires a compatible stereo model.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\"."
        },
        {
          "id": "reads_file",
          "label": "POD5 file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: POD5 for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"signal.pod5\"."
        },
        {
          "id": "reads_directory",
          "label": "POD5 directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more POD5 files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"pod5s\"."
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "pairs",
          "label": "Template and complement pairs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--pairs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the read ID pairs to use for duplex calling.\nValue: Plain text with one template ID, one space and one complement ID per line. Use the complete identifiers carried by the input.\nIf omitted: Signal-based pairing can be inferred. Basespace mode requires the pair file.\nConditions: Use the original paired read identifiers and terminate the final line. A listed pair alone does not guarantee a duplex record.\nExample: Use \"paired.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "reference",
          "label": "Alignment reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--reference",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map called reads to the supplied reference during calling.\nValue: A reference sequence file or a compatible minimap index for an applicable output mode.\nIf omitted: Leave reads unaligned.\nConditions: For reference-based CRAM use a FASTA reference. Keep a matching reference accessible when reading the output.\nExample: Use \"reference.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--reference"
          },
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
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 37,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "modified_bases",
          "label": "Modified-base codes",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--modified-bases",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Request supported modification calls along with the ordinary base calls.\nValue: One release-supported modification code per list element, passed as separate native words.\nIf omitted: Apply no additional code selection. A model selector may already specify modification models.\nConditions: Use codes compatible with the chosen simplex model and chemistry. Use tag-preserving output and one modification selection method.\nExample: Use [\"5mC_5hmC\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases"
          }
        },
        {
          "id": "modified_bases_models",
          "label": "Modified-base model names",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--modified-bases-models",
            "valueFrom": "$(tf_csv_word_v1(self))"
          },
          "doc": "Purpose: Select explicit modification models to accompany the primary model.\nValue: An ordered list of compatible model names joined into a single comma-delimited argument. Individual names may not contain commas.\nIf omitted: Use the models implied by the primary selection, if any.\nConditions: Use one selection method with HTS output. A direct CLI can also use model paths visible to the container. This name-based field does not stage those directories.\nExample: Use [\"dna_r10.4.1_e8.2_400bps_hac@v5.2.0_5mC_5hmC@v2\"].",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-models"
          }
        },
        {
          "id": "modified_bases_threshold",
          "label": "Modification probability cutoff",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--modified-bases-threshold"
          },
          "doc": "Purpose: Set the emission threshold for modification probabilities in an all-context model.\nValue: A probability from 0 through 1 inclusive.\nIf omitted: Use the modification caller's release configuration.\nConditions: Applies when modification calling is active. Values outside the interval are rejected.\nExample: Use 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-threshold"
          }
        },
        {
          "id": "modified_bases_batchsize",
          "label": "Modification-model batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--modified-bases-batchsize"
          },
          "doc": "Purpose: Set the number of items processed together by the modification model.\nValue: A positive integer batch size suitable for the selected model and device.\nIf omitted: Use the modification caller's batch configuration.\nConditions: Applies when a matching modification model is active. The available memory limits practical sizes.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--modified-bases-batchsize"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count used by the basespace processing path where applicable.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The release help displays 0. Signal-model inference is also controlled by the selected device and batch size.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
                "input": "model_selector"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "device"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "pairs"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "reference"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "threads"
              },
              {
                "input": "batchsize"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-model-selector-model-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_selector"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "model_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-model-selector-or-model-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_selector"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "model_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "requires-bed-file-reference",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "doc": "The native caller requires an alignment reference when requesting BED overlap tags.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bed_file"
              }
            }
          },
          {
            "key": "exclusive-modified-bases-modified-bases-models",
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "threshold-ge",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 0
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "threshold-le",
            "severity": "error",
            "assert": {
              "op": "le",
              "ref": {
                "input": "modified_bases_threshold"
              },
              "value": 1
            },
            "doc": "Use a modification probability between zero and one inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "modified_bases_threshold"
              }
            }
          },
          {
            "key": "exclusive-emit-fastq-modified-bases",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The native signal-space duplex pipeline rejects FASTQ when using modification models.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-modified-bases-models",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "modified_bases_models"
                        }
                      },
                      {
                        "op": "count",
                        "ref": {
                          "input": "modified_bases_models"
                        },
                        "min": 1
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The native signal-space duplex pipeline rejects FASTQ when using modification models.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "signal-pairs",
            "label": "Call paired signal reads",
            "doc": "Use a compatible model cache and POD5 from the same run. Look for duplex records and inspect the duplex count in stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "model_directory"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "pairs"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "reference"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "modified_bases"
              },
              {
                "input": "modified_bases_models"
              },
              {
                "input": "modified_bases_threshold"
              },
              {
                "input": "modified_bases_batchsize"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "model_selector"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "device"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a compatible model cache and POD5 from the same run. Look for duplex records and inspect the duplex count in stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "sup"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              },
              {
                "key": "provided-pairs",
                "doc": "Use complete IDs from two strands present in the signal inputs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model_selector"
                    },
                    "value": "sup"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal-pairs.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Nested pass/fail files are written under the result directory. Inspect the formats and identifiers of the files within it.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#basespace-stdout",
      "class": "CommandLineTool",
      "label": "Basespace duplex consensus to stdout",
      "doc": "Combine existing template and complement basecalls according to a two-column read-ID file. Use complete identifiers from the same SAM or BAM. For mapped results, save the consensus reads and supply them to the Dorado aligner entry. The combined reference-alignment form did not produce a usable result in this release check.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "duplex",
        "basespace"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "Basecalled strands",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the previously called strands.\nValue: SAM or BAM containing both read IDs.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"paired.sam\"."
        },
        {
          "id": "pairs",
          "label": "Template and complement pairs",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--pairs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the read ID pairs to use for duplex calling.\nValue: Plain text with one template ID, one space and one complement ID per line. Use the complete identifiers carried by the input.\nIf omitted: Signal-based pairing can be inferred. Basespace mode requires the pair file.\nConditions: Use the original paired read identifiers and terminate the final line. A listed pair alone does not guarantee a duplex record.\nExample: Use \"paired.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count used by the basespace processing path where applicable.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The release help displays 0. Signal-model inference is also controlled by the selected device and batch size.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --batchsize, --bed-file, --mm2-opts, --models-directory, --modified-bases, --modified-bases-batchsize, --modified-bases-models, --modified-bases-threshold, --output-dir, --read-ids, --recursive, --reference."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "verbose"
              },
              {
                "input": "threads"
              },
              {
                "input": "device"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "pairs",
            "label": "Combine the listed read pairs",
            "doc": "Each input row lists the complete template and complement identifiers. The checked artificial pair produced one 179-base duplex FASTQ record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "verbose"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Each input row lists the complete template and complement identifiers. The checked artificial pair produced one 179-base duplex FASTQ record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
                "key": "alignment-input",
                "doc": "Save this FASTQ stream as a named file for the Dorado aligner. Inspect the duplex read identifier and length before selecting the reference in the aligner form.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.txt"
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
                      "input": "min_qscore"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#basespace-directory",
      "class": "CommandLineTool",
      "label": "Basespace duplex consensus to a directory",
      "doc": "Combine existing template and complement basecalls according to a two-column read-ID file. Use complete identifiers from the same SAM or BAM. For mapped results, save the consensus reads and supply them to the Dorado aligner entry. The combined reference-alignment form did not produce a usable result in this release check.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "duplex",
        "basespace"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "Basecalled strands",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the previously called strands.\nValue: SAM or BAM containing both read IDs.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"paired.sam\"."
        },
        {
          "id": "pairs",
          "label": "Template and complement pairs",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--pairs",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the read ID pairs to use for duplex calling.\nValue: Plain text with one template ID, one space and one complement ID per line. Use the complete identifiers carried by the input.\nIf omitted: Signal-based pairing can be inferred. Basespace mode requires the pair file.\nConditions: Use the original paired read identifiers and terminate the final line. A listed pair alone does not guarantee a duplex record.\nExample: Use \"paired.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--pairs"
          }
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count used by the basespace processing path where applicable.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The release help displays 0. Signal-model inference is also controlled by the selected device and batch size.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "min_qscore",
          "label": "Minimum mean read quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--min-qscore"
          },
          "doc": "Purpose: Filter reads by their mean per-read quality score.\nValue: An integer Phred quality threshold.\nIf omitted: At the displayed default of 0, the quality threshold does not remove low-quality reads.\nConditions: With an output folder, reads below the boundary go to fail outputs. In stream mode they are discarded.\nExample: Use 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-qscore"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "Nested sequence files containing successfully paired reads.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --batchsize, --bed-file, --mm2-opts, --models-directory, --modified-bases, --modified-bases-batchsize, --modified-bases-models, --modified-bases-threshold, --read-ids, --recursive, --reference."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "threads"
              },
              {
                "input": "device"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "pairs",
            "label": "Combine the listed read pairs",
            "doc": "Each input row lists the complete template and complement identifiers. The checked artificial pair produced one 179-base duplex FASTQ record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "min_qscore"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "pairs"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Each input row lists the complete template and complement identifiers. The checked artificial pair produced one 179-base duplex FASTQ record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "pairs"
                    },
                    "value": {
                      "class": "File",
                      "location": "paired.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "duplex-output"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The paired consensus is returned in the selected format. Check the native duplex record count even on exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Nested sequence files containing successfully paired reads.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/duplex/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#align-stdout",
      "class": "CommandLineTool",
      "label": "Align named reads to stdout",
      "doc": "Align existing reads against the supplied reference using Dorado's internal alignment stage. The default preset in release 2.0.1 is lr:hq.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "aligner"
      ],
      "inputs": [
        {
          "id": "alignment_index",
          "label": "Alignment reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference for alignment.\nValue: A FASTA, FASTQ or prepared MMI reference. Use a FASTA reference for CRAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "reads_file",
          "label": "HTS file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: HTS for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"reads.fastq\"."
        },
        {
          "id": "reads_directory",
          "label": "HTS directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more HTS files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"reads-folder\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "allow_sec_supp",
          "label": "Realign secondary records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--allow-sec-supp"
          },
          "doc": "Purpose: Include secondary and supplementary input records in the alignment pass.\nValue: Enable the switch without a following value.\nIf omitted: Skip secondary and supplementary input records.\nConditions: Applies to inputs that already carry alignment flags.\nExample: Enable --allow-sec-supp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow-sec-supp"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM).",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequencing_summary",
          "type": [
            "null",
            "File"
          ],
          "label": "Sequencing summary",
          "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
          "outputBinding": {
            "glob": "sequencing_summary.txt"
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
          "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM)."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --no-sort, --output-dir."
        ],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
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
                "input": "alignment_index"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "threads"
              },
              {
                "input": "allow_sec_supp"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "file",
            "label": "Align one read file",
            "doc": "Align the two example reads. The expected SAM starts are 101 and 701 on toy. The optional BED counts per read appear in the bh tags.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "allow_sec_supp"
              }
            ],
            "common": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "bed_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Align the two example reads. The expected SAM starts are 101 and 701 on toy. The optional BED counts per read appear in the bh tags.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bed_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "intervals.bed"
                    }
                  }
                ]
              },
              {
                "key": "secondary-records",
                "doc": "Include an existing secondary alignment when realigning SAM records. The alignment-option string reaches the internal aligner as one CLI argument.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "secondary.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "allow_sec_supp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "mm2_opts"
                    },
                    "value": "-k 15"
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "duplex-consensus",
                "doc": "Read the FASTQ saved by the basespace consensus entry. Supply the matching artificial reference and BED here to return a mapped SAM record with the interval count in its bh tag.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "duplex-consensus.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "bed_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "intervals.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-file",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                "doc": "Use the named file input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "folder",
            "label": "Align a directory",
            "doc": "Use --recursive for child directories. In the release test the top level contributed one read and the nested file contributed a second.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "allow_sec_supp"
              }
            ],
            "common": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "emit_sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --recursive for child directories. In the release test the top level contributed one read and the nested file contributed a second.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "reads-folder"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-folder",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                },
                "doc": "Use the named directory input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM).",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "summary-table",
            "label": "Sequencing summary",
            "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "emit_summary"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "emit_summary"
                  },
                  "value": true
                }
              ]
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
      "id": "#align-directory",
      "class": "CommandLineTool",
      "label": "Align reads to a result directory",
      "doc": "Align existing reads against the supplied reference using Dorado's internal alignment stage. The default preset in release 2.0.1 is lr:hq.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "aligner"
      ],
      "inputs": [
        {
          "id": "alignment_index",
          "label": "Alignment reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference for alignment.\nValue: A FASTA, FASTQ or prepared MMI reference. Use a FASTA reference for CRAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "reads_file",
          "label": "HTS file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: HTS for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"reads.fastq\"."
        },
        {
          "id": "reads_directory",
          "label": "HTS directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more HTS files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"reads-folder\"."
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 23,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "no_sort",
          "label": "Skip coordinate sorting",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--no-sort"
          },
          "doc": "Purpose: Disable the alignment writer's usual coordinate sorting of named outputs.\nValue: Enable the switch without a following value.\nIf omitted: Use the default sorting policy for eligible named alignment files.\nConditions: A stream and a sorted, indexed file have different downstream uses.\nExample: Enable --no-sort.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-sort"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "allow_sec_supp",
          "label": "Realign secondary records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--allow-sec-supp"
          },
          "doc": "Purpose: Include secondary and supplementary input records in the alignment pass.\nValue: Enable the switch without a following value.\nIf omitted: Skip secondary and supplementary input records.\nConditions: Applies to inputs that already carry alignment flags.\nExample: Enable --allow-sec-supp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow-sec-supp"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read alignments inside the named directory; sorted mapped output can have a matching index.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "Read alignments inside the named directory; sorted mapped output can have a matching index.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "Read alignments inside the named directory; sorted mapped output can have a matching index."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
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
                "input": "alignment_index"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "no_sort"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "threads"
              },
              {
                "input": "allow_sec_supp"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "file",
            "label": "Align one read file",
            "doc": "Align the two example reads. The expected SAM starts are 101 and 701 on toy. The optional BED counts per read appear in the bh tags.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "no_sort"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "allow_sec_supp"
              }
            ],
            "common": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "bed_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Align the two example reads. The expected SAM starts are 101 and 701 on toy. The optional BED counts per read appear in the bh tags.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "aligned"
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bed_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "intervals.bed"
                    }
                  }
                ]
              },
              {
                "key": "indexed-cram",
                "doc": "Write a named CRAM for existing mapped reads, then keep the same FASTA for later decoding. Inspect the CRAM and its CRAI.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "mapped"
                  },
                  {
                    "ref": {
                      "input": "emit_cram"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "unsorted",
                "doc": "Limit the read count and write unsorted named alignments. Check the number of records and available companion files before downstream use.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_sort"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "max_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "first-read"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-file",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                "doc": "Use the named file input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "folder",
            "label": "Align a directory",
            "doc": "Use --recursive for child directories. In the release test the top level contributed one read and the nested file contributed a second.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "no_sort"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "allow_sec_supp"
              }
            ],
            "common": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "emit_summary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --recursive for child directories. In the release test the top level contributed one read and the nested file contributed a second.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "aligned"
                  },
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "reads-folder"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-folder",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                },
                "doc": "Use the named directory input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read alignments inside the named directory; sorted mapped output can have a matching index.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Read alignments inside the named directory; sorted mapped output can have a matching index.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#align-stdin",
      "class": "CommandLineTool",
      "label": "Align a finite read stream",
      "doc": "Align existing reads against the supplied reference using Dorado's internal alignment stage. The default preset in release 2.0.1 is lr:hq.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "aligner"
      ],
      "inputs": [
        {
          "id": "alignment_index",
          "label": "Alignment reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set the reference for alignment.\nValue: A FASTA, FASTQ or prepared MMI reference. Use a FASTA reference for CRAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "stream_source",
          "label": "Finite input for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide a complete stream of FASTQ or HTS read records.\nValue: A staged local file. Native callers may pipe the same bytes.\nIf omitted: This redirection form requires a stream source.\nConditions: CWL opens this file as stdin. Its name contributes no native argument.\nExample: Use \"reads.fastq\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "mm2_opts",
          "label": "Alignment options",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--mm2-opts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass the options string understood by Dorado's integrated aligner.\nValue: One text value, including spaces when it contains several options.\nIf omitted: Use Dorado's integrated alignment settings. The aligner command displays lr:hq as its preset.\nConditions: Only the minimap options supported inside this Dorado release apply. This field contributes one native argument.\nExample: Use \"-k 15\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--mm2-opts"
          }
        },
        {
          "id": "bed_file",
          "label": "Intervals to count",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--bed-file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Annotate aligned reads with the number of reference intervals they overlap.\nValue: A BED file with zero-based, half-open intervals on the alignment reference.\nIf omitted: Omit overlap annotation.\nConditions: Reference names must match. The alignment-record tag is bh. Inspect an alignment format that retains tags.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed-file"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "allow_sec_supp",
          "label": "Realign secondary records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--allow-sec-supp"
          },
          "doc": "Purpose: Include secondary and supplementary input records in the alignment pass.\nValue: Enable the switch without a following value.\nIf omitted: Skip secondary and supplementary input records.\nConditions: Applies to inputs that already carry alignment flags.\nExample: Enable --allow-sec-supp.",
          "taffish:cli": {
            "origin": "local",
            "long": "--allow-sec-supp"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM).",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "sequencing_summary",
          "type": [
            "null",
            "File"
          ],
          "label": "Sequencing summary",
          "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
          "outputBinding": {
            "glob": "sequencing_summary.txt"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Supply FASTQ or HTS read records on standard input and close the stream at EOF."
        },
        "stdout": {
          "role": "data",
          "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM)."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --no-sort, --output-dir, --recursive."
        ],
        "missingOutputs": [
          "The alignment reader can create a reference FASTA index beside its input if one is missing. Input-side indexes are outside the main output capture; stage matching indexes for read-only references."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout"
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
                "input": "alignment_index"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "verbose"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "threads"
              },
              {
                "input": "allow_sec_supp"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "stream",
            "label": "Align piped reads",
            "doc": "Send reads to stdin and close it. Capture the SAM with its header and mapped read records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply FASTQ or HTS read records on standard input and close the stream at EOF."
            },
            "inputs": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "verbose"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "mm2_opts"
              },
              {
                "input": "bed_file"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "allow_sec_supp"
              }
            ],
            "common": [
              {
                "input": "alignment_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "stream_source"
              },
              {
                "input": "emit_sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Send reads to stdin and close it. Capture the SAM with its header and mapped read records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fastq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment_index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "summary-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read alignments in capture.stdout (BAM by default, optionally SAM or CRAM).",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "summary-table",
            "label": "Sequencing summary",
            "doc": "When --emit-summary is selected, sequencing_summary.txt contains the header and per-read rows for this run.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/aligner/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "emit_summary"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "emit_summary"
                  },
                  "value": true
                }
              ]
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
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)",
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
      "id": "#summary-named",
      "class": "CommandLineTool",
      "label": "Summarize named reads",
      "doc": "Produce a per-read sequencing summary from Dorado HTS records. The release discovers optional columns by inspecting named inputs. Finite stdin uses the base column set.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "summary"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "Dorado SAM/BAM file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: Dorado SAM/BAM for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"calls.sam\"."
        },
        {
          "id": "reads_directory",
          "label": "Dorado SAM/BAM directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more Dorado SAM/BAM files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"sams\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the header and per-read TSV rows in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the header and per-read TSV rows in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "summary",
            "label": "Read the per-read table",
            "doc": "A named SAM with alignment, barcode and poly-A metadata produced 56 columns and two read IDs. Available columns depend on input metadata.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A named SAM with alignment, barcode and poly-A metadata produced 56 columns and two read IDs. Available columns depend on input metadata.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  }
                ]
              },
              {
                "key": "logged",
                "doc": "Read per-read fields from the TSV while keeping additional native messages in the diagnostic stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-summary",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                "doc": "Use the named file input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "folder",
            "label": "Summarize nested basecalls",
            "doc": "Read all matching files in the directory tree. The example contains one top-level and one nested read.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read all matching files in the directory tree. The example contains one top-level and one nested read.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "sams"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-folder",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                },
                "doc": "Use the named directory input.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the header and per-read TSV rows in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#summary-stdin",
      "class": "CommandLineTool",
      "label": "Summarize a finite read stream",
      "doc": "Produce a per-read sequencing summary from Dorado HTS records. The release discovers optional columns by inspecting named inputs. Finite stdin uses the base column set.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "summary"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Finite input for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide a complete stream of Dorado SAM/BAM.\nValue: A staged local file. Native callers may pipe the same bytes.\nIf omitted: This redirection form requires a stream source.\nConditions: CWL opens this file as stdin. Its name contributes no native argument.\nExample: Use \"calls.sam\"."
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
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
          "doc": "Read the header and per-read TSV rows in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Supply Dorado SAM/BAM on standard input and close the stream at EOF."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the header and per-read TSV rows in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --recursive."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout"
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
                "input": "stream_source"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "summary",
            "label": "Read the per-read table",
            "doc": "The finite stream fixture produced 20 columns and two read IDs. Use the read_id column for the count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply Dorado SAM/BAM on standard input and close the stream at EOF."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The finite stream fixture produced 20 columns and two read IDs. Use the read_id column for the count.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "calls.sam"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the header and per-read TSV rows in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/summary/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)"
    },
    {
      "id": "#trim-named",
      "class": "CommandLineTool",
      "label": "Trim named reads",
      "doc": "Trim adapters and, unless disabled, primers for the specified sequencing kit. The release handles one named read file or one finite stream per invocation.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "trim"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "Input reads",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the file to trim.\nValue: One FASTQ or HTS file.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reads.fastq\"."
        },
        {
          "id": "sequencing_kit",
          "label": "Sequencing kit",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--sequencing-kit",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the adapter and primer configuration for trimming.\nValue: The nonempty sequencing-kit identifier used for the input reads.\nIf omitted: The trim command reports an error without a kit.\nConditions: This is required even when reads arrive over stdin.\nExample: Use \"SQK-LSK114\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sequencing-kit",
            "short": "-k"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "primer_sequences",
          "label": "Primer set file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select an existing set of primer records for the trimming stage.\nValue: A prepared FASTA file in Dorado's primer format.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: For the built-in 10X_Genomics set use the separate text selection. Either choice contributes one --primer-sequences value.\nExample: Use \"primers.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "no_trim_primers",
          "label": "Keep primers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--no-trim-primers"
          },
          "doc": "Purpose: Detect and remove adapters while leaving primer trimming disabled.\nValue: Enable the switch without a following value.\nIf omitted: The trim command also looks for primers.\nConditions: Use together with the required sequencing kit.\nExample: Enable --no-trim-primers.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-trim-primers"
          }
        },
        {
          "id": "rna",
          "label": "Treat input as RNA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--rna"
          },
          "doc": "Purpose: Apply the trimming command's RNA-specific handling.\nValue: Enable the switch without a following value.\nIf omitted: Use the ordinary non-RNA trimming path.\nConditions: Select the mode that matches the supplied reads.\nExample: Enable --rna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rna"
          }
        },
        {
          "id": "primer_set",
          "label": "Built-in primer set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a primer set supplied by this release.\nValue: The published built-in name is 10X_Genomics.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: Choose this name or supply a staged custom primer FASTA.\nExample: Use \"10X_Genomics\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "verbose"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "no_trim_primers"
              },
              {
                "input": "rna"
              },
              {
                "input": "primer_set"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-primer-sequences-primer-set",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_sequences"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_set"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "known-built-in-primer",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "primer_set"
              },
              "value": "10X_Genomics"
            },
            "doc": "Choose the documented built-in primer set or use the custom FASTA input.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "primer_set"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "trim",
            "label": "Trim with the selected kit",
            "doc": "Use the applicable kit. FASTQ retains read identifiers, sequence and qualities. BAM mode discards the original alignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_trim_primers"
              },
              {
                "input": "rna"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the applicable kit. FASTQ retains read identifiers, sequence and qualities. BAM mode discards the original alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
                "key": "select-ids",
                "doc": "Emit only the matching identifier from this one-ID list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "selected.txt"
                    }
                  }
                ]
              },
              {
                "key": "custom-primers",
                "doc": "Select a prepared release-format primer FASTA for the specified kit and return FASTQ reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "primer_sequences"
                    },
                    "value": {
                      "class": "File",
                      "location": "primer-set.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
                "key": "built-in-primers",
                "doc": "Select the named 10X_Genomics primer set instead of staging a FASTA. Use at most one read for this example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "primer_set"
                    },
                    "value": "10X_Genomics"
                  },
                  {
                    "ref": {
                      "input": "max_reads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#trim-stdin",
      "class": "CommandLineTool",
      "label": "Trim a finite read stream",
      "doc": "Trim adapters and, unless disabled, primers for the specified sequencing kit. The release handles one named read file or one finite stream per invocation.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "trim"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Finite input for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide a complete stream of FASTQ or HTS reads.\nValue: A staged local file. Native callers may pipe the same bytes.\nIf omitted: This redirection form requires a stream source.\nConditions: CWL opens this file as stdin. Its name contributes no native argument.\nExample: Use \"reads.fastq\"."
        },
        {
          "id": "sequencing_kit",
          "label": "Sequencing kit",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--sequencing-kit",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the adapter and primer configuration for trimming.\nValue: The nonempty sequencing-kit identifier used for the input reads.\nIf omitted: The trim command reports an error without a kit.\nConditions: This is required even when reads arrive over stdin.\nExample: Use \"SQK-LSK114\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sequencing-kit",
            "short": "-k"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "primer_sequences",
          "label": "Primer set file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select an existing set of primer records for the trimming stage.\nValue: A prepared FASTA file in Dorado's primer format.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: For the built-in 10X_Genomics set use the separate text selection. Either choice contributes one --primer-sequences value.\nExample: Use \"primers.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "no_trim_primers",
          "label": "Keep primers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--no-trim-primers"
          },
          "doc": "Purpose: Detect and remove adapters while leaving primer trimming disabled.\nValue: Enable the switch without a following value.\nIf omitted: The trim command also looks for primers.\nConditions: Use together with the required sequencing kit.\nExample: Enable --no-trim-primers.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-trim-primers"
          }
        },
        {
          "id": "rna",
          "label": "Treat input as RNA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--rna"
          },
          "doc": "Purpose: Apply the trimming command's RNA-specific handling.\nValue: Enable the switch without a following value.\nIf omitted: Use the ordinary non-RNA trimming path.\nConditions: Select the mode that matches the supplied reads.\nExample: Enable --rna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rna"
          }
        },
        {
          "id": "primer_set",
          "label": "Built-in primer set",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--primer-sequences",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a primer set supplied by this release.\nValue: The published built-in name is 10X_Genomics.\nIf omitted: Use the primer set selected by the kit and ordinary trimming rules.\nConditions: Choose this name or supply a staged custom primer FASTA.\nExample: Use \"10X_Genomics\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--primer-sequences"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Supply FASTQ or HTS reads on standard input and close the stream at EOF."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout"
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
                "input": "stream_source"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "verbose"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "no_trim_primers"
              },
              {
                "input": "rna"
              },
              {
                "input": "primer_set"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-primer-sequences-primer-set",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_sequences"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "primer_set"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "known-built-in-primer",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "primer_set"
              },
              "value": "10X_Genomics"
            },
            "doc": "Choose the documented built-in primer set or use the custom FASTA input.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "primer_set"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "trim",
            "label": "Trim with the selected kit",
            "doc": "Use the applicable kit. FASTQ retains read identifiers, sequence and qualities. BAM mode discards the original alignments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply FASTQ or HTS reads on standard input and close the stream at EOF."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "primer_sequences"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_trim_primers"
              },
              {
                "input": "rna"
              },
              {
                "input": "primer_set"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "sequencing_kit"
              },
              {
                "input": "threads"
              },
              {
                "input": "emit_fastq"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the applicable kit. FASTQ retains read identifiers, sequence and qualities. BAM mode discards the original alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fastq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
                "key": "select-ids",
                "doc": "Emit only the matching identifier from this one-ID list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fastq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "selected.txt"
                    }
                  }
                ]
              },
              {
                "key": "keep-primers",
                "doc": "Keep primer sequences while trimming adapters from one finite input stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fastq"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_kit"
                    },
                    "value": "SQK-LSK114"
                  },
                  {
                    "ref": {
                      "input": "no_trim_primers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting unaligned BAM or the requested FASTQ in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/trim/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream_source.path)",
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
      "id": "#demultiplex",
      "class": "CommandLineTool",
      "label": "Demultiplex basecalled reads",
      "doc": "Separate basecalled reads using existing classifications or a sequencing kit. Read the identifiers in each product: an unclassified file can contain multiple reads.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "demux"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "HTS file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply one named input file.\nValue: HTS for this operation.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"calls.sam\"."
        },
        {
          "id": "reads_directory",
          "label": "HTS directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect matching inputs under a directory.\nValue: A directory with one or more HTS files.\nIf omitted: Select the other documented representation at this position.\nConditions: Select a file or a directory. Directory scanning includes subdirectories when --recursive is selected.\nExample: Use \"sams\"."
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "max_reads",
          "label": "Limit input reads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--max-reads"
          },
          "doc": "Purpose: Stop after at most the specified number of reads.\nValue: An integer count. Zero keeps the unrestricted default.\nIf omitted: Process all eligible reads.\nConditions: Use a positive value to inspect a small subset. Check the resulting read IDs and any downstream filtering.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max-reads",
            "short": "-n"
          }
        },
        {
          "id": "read_ids",
          "label": "Read identifier list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--read-ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Restrict processing to the reads named in a list.\nValue: A text file containing one complete input read identifier per line.\nIf omitted: All eligible input reads participate.\nConditions: The identifiers must refer to reads in the selected inputs.\nExample: Use \"selected.txt\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-ids",
            "short": "-l"
          }
        },
        {
          "id": "emit_fastq",
          "label": "FASTQ output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--emit-fastq"
          },
          "doc": "Purpose: Write the called or processed sequences and base qualities as FASTQ.\nValue: Enable the switch without a following value.\nIf omitted: Use the default HTS output mode.\nConditions: FASTQ cannot retain alignment records or modified-base tags. Select only one explicit output format.\nExample: Enable --emit-fastq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-fastq"
          }
        },
        {
          "id": "emit_sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--emit-sam"
          },
          "doc": "Purpose: Emit text SAM records and their header.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: Choose at most one explicit output format.\nExample: Enable --emit-sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-sam"
          }
        },
        {
          "id": "emit_cram",
          "label": "CRAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--emit-cram"
          },
          "doc": "Purpose: Emit CRAM records for compact storage.\nValue: Enable the switch without a following value.\nIf omitted: Use the default alignment-record output mode.\nConditions: For reference-based alignment provide the reference FASTA. The aligner rejects a prebuilt MMI reference for this mode. Reading the result can require the same FASTA.\nExample: Enable --emit-cram.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-cram"
          }
        },
        {
          "id": "emit_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--emit-summary"
          },
          "doc": "Purpose: Write a tab-separated sequencing summary in addition to the main output.\nValue: Enable the switch without a following value.\nIf omitted: Produce the main reads or alignments without this extra table.\nConditions: Read sequencing_summary.txt in the output root. With a streamable command and no folder it can appear in the working directory.\nExample: Enable --emit-summary.",
          "taffish:cli": {
            "origin": "local",
            "long": "--emit-summary"
          }
        },
        {
          "id": "sort_bam",
          "label": "Sort mapped files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--sort-bam"
          },
          "doc": "Purpose: Coordinate-sort mapped BAM or CRAM partitions produced by demux.\nValue: Enable the switch without a following value.\nIf omitted: Write partitions under the default unsorted policy.\nConditions: Existing-label mode already preserves mapping. With kit classification enable --no-trim so the recorded alignment can be retained.\nExample: Enable --sort-bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-bam"
          }
        },
        {
          "id": "no_classify",
          "label": "Use existing barcode assignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--no-classify"
          },
          "doc": "Purpose: Use classifications already present in the read data to partition the outputs.\nValue: Enable the switch without a following value.\nIf omitted: Select a kit to perform classification when running demux.\nConditions: Choose exactly one of existing-label mode and a kit. Inspect the actual partitions, including unclassified.\nExample: Enable --no-classify.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-classify"
          }
        },
        {
          "id": "kit_name",
          "label": "Barcoding kit",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--kit-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the barcoding arrangement used to classify reads.\nValue: A kit identifier from this release's help or the registered name of a supplied custom arrangement.\nIf omitted: Simplex basecalling leaves barcode classification disabled. Demultiplexing requires a kit or its existing-label mode.\nConditions: The selected kit must match the input library or the supplied arrangement.\nExample: Use \"SQK-NBD114-24\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--kit-name"
          }
        },
        {
          "id": "sample_sheet",
          "label": "Sample sheet",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 34,
            "prefix": "--sample-sheet",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign sample labels and restrict the barcode combinations from the selected run.\nValue: A Dorado-compatible CSV sample sheet with matching run and barcode information.\nIf omitted: Keep the ordinary barcode labels and eligibility.\nConditions: Use with barcode classification. The native demux help limits this option to classification mode.\nExample: Use \"samples.csv\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--sample-sheet"
          }
        },
        {
          "id": "barcode_both_ends",
          "label": "Require both barcoded ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--barcode-both-ends"
          },
          "doc": "Purpose: Require the barcode classification evidence at both ends of eligible reads.\nValue: Enable the switch without a following value.\nIf omitted: Use the default barcode classification criterion.\nConditions: Relevant to double-ended barcoding kits when classification is active.\nExample: Enable --barcode-both-ends.",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-both-ends"
          }
        },
        {
          "id": "barcode_arrangement",
          "label": "Barcode arrangement",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 36,
            "prefix": "--barcode-arrangement",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the arrangement definition for the named custom kit.\nValue: A Dorado barcode-arrangement TOML file.\nIf omitted: Use the built-in arrangement for the selected kit.\nConditions: Specify the matching kit name. Any custom sequence file must agree with this definition.\nExample: Use \"arrangement.toml\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-arrangement"
          }
        },
        {
          "id": "barcode_sequences",
          "label": "Barcode sequence file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 37,
            "prefix": "--barcode-sequences",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the predefined barcode records referenced by a custom kit arrangement.\nValue: A local FASTA file of barcode records named by the arrangement.\nIf omitted: Use the known barcode records available to this release.\nConditions: During simplex basecalling the release requires both the kit name and a custom arrangement for this file.\nExample: Use \"barcodes.fasta\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--barcode-sequences"
          }
        },
        {
          "id": "no_trim",
          "label": "Keep untrimmed sequence",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--no-trim"
          },
          "doc": "Purpose: Keep barcode sequence and existing mapping coordinates during barcode classification.\nValue: Enable the switch without a following value.\nIf omitted: Kit classification trims by default. Existing-label mode implicitly keeps the original mapping.\nConditions: Required for coordinate sorting in kit-classification mode.\nExample: Enable --no-trim.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-trim"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The primary products are nested files in the result directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": [
            "null",
            "Directory"
          ],
          "label": "Result directory",
          "doc": "Nested FASTQ, SAM, CRAM or BAM bins. Sorted BAM bins can have indexes. With --emit-summary, sequencing_summary.txt reports each read separately. With an existing input directory containing no eligible files, this release can exit before creating the output directory.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "The primary products are nested files in the result directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "sort_bam"
              },
              {
                "input": "no_classify"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "no_trim"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-reads-file-reads-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_file"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reads_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-reads-file-or-reads-directory",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_file"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reads_directory"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-no-classify-kit-name",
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
                          "input": "no_classify"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "no_classify"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "kit_name"
                    }
                  }
                ]
              }
            },
            "doc": "Dorado requires one of existing labels and classification with a kit.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "require-no-classify-or-kit-name",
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
                        "input": "no_classify"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_classify"
                      },
                      "value": true
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "kit_name"
                  }
                }
              ]
            },
            "doc": "Supply one representation for this native positional argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-sam",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-fastq-emit-cram",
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
                          "input": "emit_fastq"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_fastq"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-emit-sam-emit-cram",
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
                          "input": "emit_sam"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_sam"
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
                          "input": "emit_cram"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "emit_cram"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "The release parser accepts only one explicit output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "sort-preserves-mapping",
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
                        "input": "no_classify"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_classify"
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
                        "input": "no_trim"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_trim"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Sorting BAM requires existing-label mode or explicit preservation of the mapping in kit mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "sort_bam"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sort_bam"
                  },
                  "value": true
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "labels",
            "label": "Separate previously classified reads",
            "doc": "Retain existing mappings and separate by the release's grouping metadata. With the two separate one-read files the example writes two indexed BAM bins.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "no_classify"
              },
              {
                "input": "sort_bam"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_file"
              },
              {
                "input": "verbose"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "no_trim"
              }
            ],
            "common": [
              {
                "input": "reads_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "no_classify"
              },
              {
                "input": "sort_bam"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retain existing mappings and separate by the release's grouping metadata. With the two separate one-read files the example writes two indexed BAM bins.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "sams"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "bins"
                  },
                  {
                    "ref": {
                      "input": "no_classify"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sort_bam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "combined",
                "doc": "Inspect the read-level summary for a combined file. Both fixture reads can share one unclassified output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "bins"
                  },
                  {
                    "ref": {
                      "input": "no_classify"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "emit_fastq"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-labels",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "no_classify"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_classify"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Use the recorded classifications for this task.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "classify",
            "label": "Classify against a kit",
            "doc": "Use the kit corresponding to the reads. Default barcode trimming removes prior mapping information.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "threads"
              },
              {
                "input": "reads_directory"
              },
              {
                "input": "verbose"
              },
              {
                "input": "recursive"
              },
              {
                "input": "max_reads"
              },
              {
                "input": "read_ids"
              },
              {
                "input": "emit_fastq"
              },
              {
                "input": "emit_sam"
              },
              {
                "input": "emit_cram"
              },
              {
                "input": "sort_bam"
              },
              {
                "input": "no_classify"
              },
              {
                "input": "sample_sheet"
              },
              {
                "input": "barcode_both_ends"
              },
              {
                "input": "barcode_arrangement"
              },
              {
                "input": "barcode_sequences"
              },
              {
                "input": "no_trim"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "kit_name"
              },
              {
                "input": "emit_summary"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the kit corresponding to the reads. Default barcode trimming removes prior mapping information.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "bins"
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "SQK-NBD114-24"
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "retain-mapping",
                "doc": "Request both barcoded ends, preserve the original mapping and coordinate-sort the eligible BAM partitions.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "SQK-NBD114-24"
                  },
                  {
                    "ref": {
                      "input": "barcode_both_ends"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_trim"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sort_bam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "mapped-bins"
                  },
                  {
                    "ref": {
                      "input": "emit_summary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "sample-sheet",
                "doc": "Read matching sample-sheet aliases when classifying with a kit. The example selects a single read ID and outputs SAM files.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.sam"
                    }
                  },
                  {
                    "ref": {
                      "input": "kit_name"
                    },
                    "value": "SQK-NBD114-24"
                  },
                  {
                    "ref": {
                      "input": "sample_sheet"
                    },
                    "value": {
                      "class": "File",
                      "location": "assignments.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "read_ids"
                    },
                    "value": {
                      "class": "File",
                      "location": "selected.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "emit_sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "sample-bins"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-classify",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "kit_name"
                  }
                },
                "doc": "Select a kit to perform classification.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The primary products are nested files in the result directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Nested FASTQ, SAM, CRAM or BAM bins. Sorted BAM bins can have indexes. With --emit-summary, sequencing_summary.txt reports each read separately. With an existing input directory containing no eligible files, this release can exit before creating the output directory.",
            "kind": "directory",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/demux/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#models-list",
      "class": "CommandLineTool",
      "label": "List model names in the log",
      "doc": "Read the model names grouped by family on standard error.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "download",
        "--list"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "This human-readable query writes the model inventory to capture.stderr. Standard output is empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "This human-readable query writes the model inventory to capture.stderr. Standard output is empty."
        },
        "stderr": {
          "role": "mixed",
          "doc": "Model family headings and identifiers share stderr with timestamped logging."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
            "label": "List model names in the log",
            "doc": "Read the model names grouped by family on standard error.",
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
                "doc": "Read the model names grouped by family on standard error.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "This human-readable query writes the model inventory to capture.stderr. Standard output is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Model family headings and identifiers share stderr with timestamped logging.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#models-list-yaml",
      "class": "CommandLineTool",
      "label": "List model names as YAML",
      "doc": "Read the flat family-to-name lists on stdout.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "download",
        "--list-yaml"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
            "label": "List model names as YAML",
            "doc": "Read the flat family-to-name lists on stdout.",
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
                "doc": "Read the flat family-to-name lists on stdout.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#models-list-structured",
      "class": "CommandLineTool",
      "label": "List models by chemistry",
      "doc": "Read the chemistry-indexed catalogue on stdout. Its native JSON serialization is also valid YAML.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "download",
        "--list-structured"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the requested report in capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read the requested report in capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
            "label": "List models by chemistry",
            "doc": "Read the chemistry-indexed catalogue on stdout. Its native JSON serialization is also valid YAML.",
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
                "doc": "Read the chemistry-indexed catalogue on stdout. Its native JSON serialization is also valid YAML.",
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the requested report in capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#download-models",
      "class": "CommandLineTool",
      "label": "Acquire models in the job directory",
      "doc": "Select a registered model ID or let the release infer the model from signal chemistry. The native default model is all. Acquisition requires an available source when model files are missing.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "download"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Model to acquire",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a named model, chemistry-dependent model selector, or the release's complete set.\nValue: A native model ID, a selector such as hac with compatible POD5 data, or all.\nIf omitted: On a download operation the native default is all.\nConditions: A cached copy can be reused. Fresh acquisition needs access to the model host and a writable destination. Listing modes exit before acquisition.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "data",
          "label": "POD5 selection input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--data",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the signal file's chemistry to resolve a model selector.\nValue: One POD5 file with compatible acquisition metadata.\nIf omitted: A fully named model can be selected without reading POD5.\nConditions: This is an option on download. A directory of POD5 files can be supplied using the directory form.\nExample: Use \"signals.pod5\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--data"
          }
        },
        {
          "id": "data_directory",
          "label": "POD5 selection directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--data",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the signal file's chemistry to resolve a model selector.\nValue: A directory containing matching POD5 data.\nIf omitted: A fully named model can be selected without reading POD5.\nConditions: This is an option on download. A directory of POD5 files can be supplied using the directory form.\nExample: Use \"pod5s\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--data"
          }
        },
        {
          "id": "recursive",
          "label": "Search subdirectories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--recursive"
          },
          "doc": "Purpose: Include matching data files below the input directory.\nValue: Enable the switch without a following value.\nIf omitted: Inspect the supplied file or direct children of the input folder.\nConditions: Select this only for a directory input. Watch for duplicate read identifiers across different files.\nExample: Enable --recursive.",
          "taffish:cli": {
            "origin": "local",
            "long": "--recursive",
            "short": "-r"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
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
          "doc": "The job directory holds the model directories. Progress and errors appear on stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "models",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "label": "Downloaded models",
          "doc": "Matching model directories under the runner's working directory. This release lists names beginning with dna_, rna or herro.",
          "outputBinding": {
            "glob": [
              "dna_*",
              "rna*",
              "herro*"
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
          "role": "data",
          "doc": "The job directory holds the model directories. Progress and errors appear on stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --list, --list-structured, --list-yaml, --models-directory."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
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
                "input": "model"
              },
              {
                "input": "data"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-data-data-directory",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "data"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "data_directory"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "named",
            "label": "Acquire one explicit model",
            "doc": "Supply the complete registered model identifier. The ordinary downloader uses the job working directory.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "data"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "model"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the complete registered model identifier. The ordinary downloader uses the job working directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-named",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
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
                              "input": "data"
                            }
                          },
                          {
                            "op": "defined",
                            "ref": {
                              "input": "data_directory"
                            }
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Select a complete model ID without using signal-based resolution.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model-folders"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "chemistry",
            "label": "Resolve a model from signal data",
            "doc": "Supply matching POD5 and an accuracy selector. The data are read for chemistry selection.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "data"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "recursive"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply matching POD5 and an accuracy selector. The data are read for chemistry selection.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "fast@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "data_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "pod5s"
                    }
                  },
                  {
                    "ref": {
                      "input": "recursive"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-signal",
                "doc": "Resolve the requested release model using the chemistry of one named POD5. The offline replay reuses the already prepared model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "fast@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "data"
                    },
                    "value": {
                      "class": "File",
                      "location": "signal.pod5"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-chemistry",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "model"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "data_directory"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Provide a model selector and the signal input used for chemistry selection.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model-folders"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "all-models",
            "label": "Request the full native model set",
            "doc": "With the model selector omitted the release requests all registered models; allow for their aggregate storage and download requirements.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "data"
              },
              {
                "input": "data_directory"
              },
              {
                "input": "recursive"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With the model selector omitted the release requests all registered models; allow for their aggregate storage and download requirements.",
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
                "key": "choose-all-models",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "model"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "model"
                      },
                      "value": "all"
                    }
                  ]
                },
                "doc": "Omit the native selector or use all to request the model set.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "model-folders"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The job directory holds the model directories. Progress and errors appear on stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "model-folders",
            "label": "Model directories",
            "doc": "Matching model directories under the runner's working directory. This release lists names beginning with dna_, rna or herro.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#models-cache",
      "class": "CommandLineTool",
      "label": "Reuse a model in an existing directory",
      "doc": "Check the requested explicit model in an already prepared cache. The destination must already exist. To acquire missing models into a native cache, that directory also needs write access.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "download"
      ],
      "inputs": [
        {
          "id": "model",
          "label": "Model to acquire",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--model",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select a named model, chemistry-dependent model selector, or the release's complete set.\nValue: A native model ID, a selector such as hac with compatible POD5 data, or all.\nIf omitted: On a download operation the native default is all.\nConditions: A cached copy can be reused. Fresh acquisition needs access to the model host and a writable destination. Listing modes exit before acquisition.\nExample: Use \"dna_r10.4.1_e8.2_400bps_fast@v5.2.0\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model"
          }
        },
        {
          "id": "models_directory",
          "label": "Existing model cache",
          "type": "Directory",
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: Use a cache containing this model for offline use. Native download also accepts the older spelling --directory.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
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
          "doc": "The native downloader reports cache reuse through its logs; the prepared input cache remains a caller-owned resource.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "The native downloader reports cache reuse through its logs; the prepared input cache remains a caller-owned resource."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --data, --list, --list-structured, --list-yaml, --recursive."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout"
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
                "input": "model"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "prepared",
            "label": "Reuse a complete registered model",
            "doc": "An already present registered model can be found with the network disabled.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "model"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "model"
              },
              {
                "input": "models_directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "An already present registered model can be found with the network disabled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "model"
                    },
                    "value": "dna_r10.4.1_e8.2_400bps_fast@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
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
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native downloader reports cache reuse through its logs; the prepared input cache remains a caller-owned resource.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/download/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-signal-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#correct-reads",
      "class": "CommandLineTool",
      "label": "Correct reads or compute their overlaps",
      "doc": "Supply one FASTQ file. Correction normally computes overlaps, then uses the herro model for consensus. You can also supply saved overlaps, emit just the PAF or report the number of index blocks.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "correct"
      ],
      "inputs": [
        {
          "id": "reads_file",
          "label": "Reads to correct",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the read set to correct or use for overlap calculations.\nValue: A FASTQ file with stable distinct read names. Consensus uses the corresponding FASTQ .fai index.\nIf omitted: This form requires this input.\nConditions: Stage the matching .fai beside a read-only FASTQ for consensus. With a writable input directory the native reader can build its index. PAF-only and block-count modes do not require this index on the checked fixture.\nExample: Use \"overlaps.fastq\".",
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
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "infer_threads",
          "label": "Inference threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--infer-threads"
          },
          "doc": "Purpose: Set the workers used for model inference.\nValue: An integer thread count.\nIf omitted: The fixed linux/amd64 build displays 3 inference threads.\nConditions: A data or count-only path that skips inference does not use model workers.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infer-threads"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "model_path",
          "label": "Correction model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--model-path",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the correction model weights and configuration from this directory.\nValue: A complete local herro-v1 model directory.\nIf omitted: A consensus correction can acquire herro-v1. The --to-paf path bypasses this model step.\nConditions: For offline consensus use an already prepared model. Counting blocks alone also reaches model selection unless --to-paf is set or a local model is supplied.\nExample: Use \"herro-v1\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-path",
            "short": "-m"
          }
        },
        {
          "id": "from_paf",
          "label": "Existing overlap alignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--from-paf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use saved overlaps instead of recomputing them before correction.\nValue: A PAF file for the same input reads, with the expected alignment information.\nIf omitted: Compute overlaps from the input FASTQ.\nConditions: Identifiers and positions must refer to the same reads.\nExample: Use \"overlaps.paf\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--from-paf",
            "short": "-p"
          }
        },
        {
          "id": "to_paf",
          "label": "Emit overlaps only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--to-paf"
          },
          "doc": "Purpose: Generate pairwise overlap records on stdout and skip the consensus model.\nValue: Enable the switch without a following value.\nIf omitted: A normal correction run produces consensus reads.\nConditions: The block-count query takes priority when both options are set.\nExample: Enable --to-paf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--to-paf"
          }
        },
        {
          "id": "resume_from",
          "label": "Completed correction IDs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--resume-from",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Skip reads already written by an interrupted correction run.\nValue: A whitespace-delimited file with one completed read identifier in the first column per line. A matching FASTA index can be used.\nIf omitted: Start correction with the full input.\nConditions: Do not combine a resume list with block counting or an explicit block ID.\nExample: Use \"finished.fai\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume-from"
          }
        },
        {
          "id": "batch_size",
          "label": "Correction inference batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--batch-size"
          },
          "doc": "Purpose: Set the batch size for the correction model.\nValue: An integer number of inference items. Zero requests automatic sizing.\nIf omitted: Use the native automatic detection.\nConditions: Applicable to consensus correction with a compatible model.\nExample: Use 8.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batch-size",
            "short": "-b"
          }
        },
        {
          "id": "index_size",
          "label": "Overlap index size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--index-size",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the size of each input block indexed for overlap detection.\nValue: A size in the release's accepted numeric notation, such as 1M or 8G.\nIf omitted: Use the displayed 8G index setting.\nConditions: Reuse the same input order and index size for counting and selecting mapping blocks.\nExample: Use \"1M\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--index-size",
            "short": "-i"
          }
        },
        {
          "id": "compute_num_blocks",
          "label": "Count index blocks",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--compute-num-blocks"
          },
          "doc": "Purpose: Return the number of mapping blocks as one integer on stdout.\nValue: Enable the switch without a following value.\nIf omitted: Continue with mapping or consensus correction.\nConditions: Cannot be combined with a resume list. Select --to-paf for a model-free count.\nExample: Enable --compute-num-blocks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compute-num-blocks"
          }
        },
        {
          "id": "run_block_id",
          "label": "Mapping block ID",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--run-block-id"
          },
          "doc": "Purpose: Process a single mapping block.\nValue: A zero-based nonnegative integer smaller than the number of applicable blocks.\nIf omitted: Process all selected mapping blocks.\nConditions: Cannot be combined with a resume list. Derive the count for this input and index size.\nExample: Use 0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--run-block-id"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The selected task returns corrected sequences in FASTA, overlap rows in PAF, or a single block count on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "The selected task returns corrected sequences in FASTA, overlap rows in PAF, or a single block count on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Consensus can build a FASTQ index beside a writable input. An input-side index is outside the job output collection. Stage the matching .fai for a read-only FASTQ."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout"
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
                "input": "reads_file"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "model_path"
              },
              {
                "input": "from_paf"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "index_size"
              },
              {
                "input": "compute_num_blocks"
              },
              {
                "input": "run_block_id"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-compute-num-blocks-resume-from",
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
                          "input": "compute_num_blocks"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "compute_num_blocks"
                        },
                        "value": true
                      }
                    ]
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "resume_from"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "exclusive-run-block-id-resume-from",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "run_block_id"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "resume_from"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "nonnegative-block",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "run_block_id"
              },
              "value": 0
            },
            "doc": "Block identifiers start at zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "run_block_id"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "consensus",
            "label": "Produce corrected FASTA",
            "doc": "Use a read set with sufficient overlaps and a prepared compatible correction model for offline consensus.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "model_path"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "verbose"
              },
              {
                "input": "from_paf"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "index_size"
              },
              {
                "input": "compute_num_blocks"
              },
              {
                "input": "run_block_id"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "model_path"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a read set with sufficient overlaps and a prepared compatible correction model for offline consensus.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "model_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "herro-v1"
                    }
                  }
                ]
              },
              {
                "key": "existing-overlaps",
                "doc": "Read compatible saved overlap coordinates for the same source reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "model_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "herro-v1"
                    }
                  },
                  {
                    "ref": {
                      "input": "from_paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  }
                ]
              },
              {
                "key": "resume",
                "doc": "Use IDs from a previous corrected FASTA index to skip completed reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "model_path"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "herro-v1"
                    }
                  },
                  {
                    "ref": {
                      "input": "resume_from"
                    },
                    "value": {
                      "class": "File",
                      "location": "finished.fai"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-consensus",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "to_paf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "to_paf"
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
                              "input": "compute_num_blocks"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "compute_num_blocks"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                "doc": "Use the consensus output mode.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "overlaps",
            "label": "Compute overlap PAF",
            "doc": "Write directed read-to-read overlaps. In the three-read example, six rows represent six directed pairs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "index_size"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "verbose"
              },
              {
                "input": "model_path"
              },
              {
                "input": "from_paf"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "compute_num_blocks"
              },
              {
                "input": "run_block_id"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "index_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write directed read-to-read overlaps. In the three-read example, six rows represent six directed pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "to_paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "index_size"
                    },
                    "value": "1M"
                  }
                ]
              },
              {
                "key": "one-block",
                "doc": "Compute overlaps just for zero-based block 0.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "to_paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "index_size"
                    },
                    "value": "1M"
                  },
                  {
                    "ref": {
                      "input": "run_block_id"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-overlaps",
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
                            "input": "to_paf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "to_paf"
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
                              "input": "compute_num_blocks"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "compute_num_blocks"
                            },
                            "value": true
                          }
                        ]
                      }
                    }
                  ]
                },
                "doc": "Select overlap output without the block-count query.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "count",
            "label": "Count index blocks",
            "doc": "The checked fixture prints 1. Including --to-paf bypasses the correction-model acquisition step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "index_size"
              },
              {
                "input": "compute_num_blocks"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "verbose"
              },
              {
                "input": "model_path"
              },
              {
                "input": "from_paf"
              },
              {
                "input": "resume_from"
              },
              {
                "input": "batch_size"
              },
              {
                "input": "run_block_id"
              }
            ],
            "common": [
              {
                "input": "reads_file"
              },
              {
                "input": "device"
              },
              {
                "input": "threads"
              },
              {
                "input": "to_paf"
              },
              {
                "input": "index_size"
              },
              {
                "input": "compute_num_blocks"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The checked fixture prints 1. Including --to-paf bypasses the correction-model acquisition step.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.fastq"
                    }
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "to_paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "index_size"
                    },
                    "value": "1M"
                  },
                  {
                    "ref": {
                      "input": "compute_num_blocks"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-count",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "compute_num_blocks"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "compute_num_blocks"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Request the number of blocks.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected task returns corrected sequences in FASTA, overlap rows in PAF, or a single block count on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/correct/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-audit-01/result.json"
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
      "id": "#polish-stdout",
      "class": "CommandLineTool",
      "label": "Polish a draft to stdout",
      "doc": "Polish a draft with coordinate-sorted alignments from compatible basecalls.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "polish"
      ],
      "inputs": [
        {
          "id": "aligned_bam",
          "label": "Indexed read alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the coordinate-sorted read alignments for this reference.\nValue: BAM accompanied by an HTS-compatible BAI or CSI index. Keep the index next to the BAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"aligned.bam\".",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "draft_reference",
          "label": "Draft assembly",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the same sequence names and coordinate lengths as the BAM.\nValue: The draft or reference in FASTA format; stage its matching .fai when available.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "infer_threads",
          "label": "Inference threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--infer-threads"
          },
          "doc": "Purpose: Set the workers used for model inference.\nValue: An integer thread count.\nIf omitted: The fixed linux/amd64 build displays 2 inference threads.\nConditions: A data or count-only path that skips inference does not use model workers.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infer-threads"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "bacteria",
          "label": "Bacterial polishing model selection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--bacteria"
          },
          "doc": "Purpose: Request the release's polishing model selection for bacterial or plasmid consensus.\nValue: Enable the switch without a following value.\nIf omitted: Use the ordinary model resolution for the BAM's basecaller metadata.\nConditions: Requires a compatible prepared polishing model and input BAM.\nExample: Enable --bacteria.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bacteria"
          }
        },
        {
          "id": "qualities",
          "label": "Emit consensus quality scores",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--qualities"
          },
          "doc": "Purpose: Write per-base consensus qualities in FASTQ format.\nValue: Enable the switch without a following value.\nIf omitted: Write the ordinary consensus as FASTA.\nConditions: When writing variants to stdout, consensus is available alongside them only in directory mode.\nExample: Enable --qualities.",
          "taffish:cli": {
            "origin": "local",
            "long": "--qualities",
            "short": "-q"
          }
        },
        {
          "id": "vcf",
          "label": "Output variant sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--vcf"
          },
          "doc": "Purpose: Request polished variant sites in VCF format.\nValue: Enable the switch without a following value.\nIf omitted: Emit only the consensus unless another variant mode is chosen.\nConditions: Choose one of VCF and gVCF. With an output directory the consensus and variants.vcf can both be saved.\nExample: Enable --vcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vcf"
          }
        },
        {
          "id": "gvcf",
          "label": "Output genome VCF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Include reference-confidence records in the variant output.\nValue: Enable the switch without a following value.\nIf omitted: Emit only the consensus unless another variant mode is chosen.\nConditions: Choose one of VCF and gVCF. The directory output name remains variants.vcf.\nExample: Enable --gvcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "ambig_ref",
          "label": "Consider ambiguous reference bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--ambig-ref"
          },
          "doc": "Purpose: Include ambiguous reference positions during variant decoding.\nValue: Enable the switch without a following value.\nIf omitted: Use the native treatment that excludes them from this optional decoding step.\nConditions: Applies when generating variant calls.\nExample: Enable --ambig-ref.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ambig-ref"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "draft_batchsize",
          "label": "Draft batch size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--draft-batchsize",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Group approximately this many draft bases for processing.\nValue: A positive integer size, optionally using the native size suffixes such as M.\nIf omitted: The native draft batch is 200M bases.\nConditions: The input draft can contain multiple contigs.\nExample: Use \"10M\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--draft-batchsize"
          }
        },
        {
          "id": "encoding_batchsize",
          "label": "Encoding batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--encoding-batchsize"
          },
          "doc": "Purpose: Choose how many windows to encode together.\nValue: An integer number of windows. Zero uses the thread count.\nIf omitted: Use the release default of 0.\nConditions: Controls input encoding independently of the inference batch.\nExample: Use 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--encoding-batchsize"
          }
        },
        {
          "id": "bam_chunk",
          "label": "BAM chunk span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--bam-chunk"
          },
          "doc": "Purpose: Set the span of reference or draft bases loaded from the BAM at once.\nValue: A positive integer number of reference bases.\nIf omitted: The displayed native span is 1000000 bases.\nConditions: Use an indexed, coordinate-sorted BAM whose dictionary agrees with the reference.\nExample: Use 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-chunk"
          }
        },
        {
          "id": "bam_subchunk",
          "label": "Parallel BAM subchunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--bam-subchunk"
          },
          "doc": "Purpose: Divide each draft chunk into smaller regions for parallel work.\nValue: A positive integer number of draft bases.\nIf omitted: Use 100000 bases.\nConditions: When the requested subchunk exceeds the outer chunk, the implementation can reduce it to the outer chunk size.\nExample: Use 10000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-subchunk"
          }
        },
        {
          "id": "no_fill_gaps",
          "label": "Keep uncovered segments separate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--no-fill-gaps"
          },
          "doc": "Purpose: Write supported consensus segments without filling the intervening gaps from the draft.\nValue: Enable the switch without a following value.\nIf omitted: Use the draft sequence to bridge gaps unless a fill character is chosen.\nConditions: Fragmented output can contain multiple records for one input contig.\nExample: Enable --no-fill-gaps.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-fill-gaps"
          }
        },
        {
          "id": "fill_char",
          "label": "Gap fill character",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--fill-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the character used when filling consensus gaps.\nValue: One character to use instead of copying the corresponding draft bases.\nIf omitted: Copy draft sequence at gaps under the ordinary filling policy.\nConditions: Relevant when gap filling is active.\nExample: Use \"N\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--fill-char"
          }
        },
        {
          "id": "regions",
          "label": "Regions to process",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to named intervals in the aligned reference.\nValue: One comma-separated string of htslib regions. Text intervals are one-based and inclusive.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"toy:101-280\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "rg",
          "label": "Read group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--RG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select reads from the indicated BAM read group.\nValue: An identifier from an @RG header record.\nIf omitted: Use the release's normal read-group selection and compatibility checks.\nConditions: Select a group whose basecalling metadata is suitable for the model.\nExample: Use \"run_demo\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--RG"
          }
        },
        {
          "id": "ignore_read_groups",
          "label": "Ignore read groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--ignore-read-groups"
          },
          "doc": "Purpose: Allow the release to process reads without selecting groups by their BAM read-group metadata.\nValue: Enable the switch without a following value.\nIf omitted: Apply ordinary read-group and model compatibility handling.\nConditions: Verify that mixing the supplied reads is appropriate for the selected model.\nExample: Enable --ignore-read-groups.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-read-groups"
          }
        },
        {
          "id": "tag_name",
          "label": "BAM tag to filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--tag-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the auxiliary tag considered when constructing alignment features.\nValue: A two-character BAM tag name.\nIf omitted: Do not select a user-specified filter tag.\nConditions: Use with the desired integer tag value. Dorado validates the length of a supplied tag name.\nExample: Use \"HP\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-name"
          }
        },
        {
          "id": "tag_value",
          "label": "BAM tag value",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--tag-value"
          },
          "doc": "Purpose: Select the integer value required by the feature-generation tag filter.\nValue: A native BAM integer tag value.\nIf omitted: The filter's displayed default value is 0.\nConditions: Specify the intended tag with --tag-name.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-value"
          }
        },
        {
          "id": "tag_keep_missing",
          "label": "Retain reads missing the tag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--tag-keep-missing"
          },
          "doc": "Purpose: Retain alignments missing the chosen filter tag.\nValue: Enable the switch without a following value.\nIf omitted: Leave the missing-tag policy to the model configuration.\nConditions: Relevant when filtering alignment tags.\nExample: Enable --tag-keep-missing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-keep-missing"
          }
        },
        {
          "id": "min_mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Exclude alignments below the selected mapping-quality threshold from model input.\nValue: An integer mapping quality.\nIf omitted: Use the model's configured cutoff.\nConditions: Applies to mapped input reads during feature generation.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "min_depth",
          "label": "Minimum read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--min-depth"
          },
          "doc": "Purpose: Skip sites whose input depth is below this count.\nValue: An integer number of reads.\nIf omitted: The release displays a minimum of 0.\nConditions: A retained site still needs usable evidence for the selected model.\nExample: Use 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-depth"
          }
        },
        {
          "id": "pass_qual_filter",
          "label": "Variant PASS threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--pass-qual-filter"
          },
          "doc": "Purpose: Choose the quality at which a reported variant passes the release's quality filter.\nValue: A numeric variant quality threshold.\nIf omitted: Use the displayed threshold of 3.\nConditions: Interpret the VCF FILTER and QUAL columns together.\nExample: Use 5.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pass-qual-filter"
          }
        },
        {
          "id": "model_override",
          "label": "Explicit inference model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 48,
            "prefix": "--model-override",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the model in this directory instead of resolving it from read metadata.\nValue: A prepared local model folder for the selected command.\nIf omitted: Resolve a compatible model using the BAM metadata and model cache.\nConditions: The native override bypasses compatibility checks. Match the actual basecaller model, chemistry and intended inference task.\nExample: Use \"polish-model\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-override"
          }
        },
        {
          "id": "regions_file",
          "label": "Regions from BED",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 49,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stage a file of intervals to process.\nValue: BED with zero-based, half-open coordinates.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read polished FASTA, FASTQ with --qualities, or variant-only VCF with --vcf or --gvcf from stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read polished FASTA, FASTQ with --qualities, or variant-only VCF with --vcf or --gvcf from stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --output-dir."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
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
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "vcf"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-regions-regions-file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions_file"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "nonnegative-batch",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "batchsize"
              },
              "value": 0
            },
            "doc": "The release rejects a negative inference batch size.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batchsize"
              }
            }
          },
          {
            "key": "exclusive-vcf-gvcf",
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
                          "input": "vcf"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "vcf"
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
                          "input": "gvcf"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "gvcf"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select one native variant output mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "positive-bam-chunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_chunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_chunk"
              }
            }
          },
          {
            "key": "positive-bam-subchunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_subchunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_subchunk"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "consensus",
            "label": "Produce polished sequence",
            "doc": "Supply a compatible indexed BAM and draft, plus prepared polishing resources. Read the resulting consensus records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "vcf"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a compatible indexed BAM and draft, plus prepared polishing resources. Read the resulting consensus records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  }
                ]
              },
              {
                "key": "qualities",
                "doc": "Retain per-base quality scores in FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "qualities"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "selected-evidence",
                "doc": "Read the selected BAM group and HP-tagged alignments only within the staged BED interval. The index and reference must match the BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "rg"
                    },
                    "value": "run-demo_dna_r10.4.1_e8.2_400bps_hac@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "tag_name"
                    },
                    "value": "HP"
                  },
                  {
                    "ref": {
                      "input": "tag_value"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "min_depth"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "regions_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "intervals.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  }
                ]
              },
              {
                "key": "chunked-consensus",
                "doc": "Process the artificial draft in smaller BAM spans and encoding batches and emit consensus. Use an explicit model only when it matches the data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_override"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "polish-model"
                    }
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "bam_chunk"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "bam_subchunk"
                    },
                    "value": 1500
                  },
                  {
                    "ref": {
                      "input": "draft_batchsize"
                    },
                    "value": "10M"
                  },
                  {
                    "ref": {
                      "input": "encoding_batchsize"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-consensus",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "vcf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "vcf"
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
                              "input": "gvcf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "gvcf"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                "doc": "Choose ordinary consensus output for this example.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "variants",
            "label": "Report differences from the draft",
            "doc": "With a named directory, variants and consensus are both returned. Stream output selects the variant report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "vcf"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "vcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With a named directory, variants and consensus are both returned. Stream output selects the variant report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "genome-vcf",
                "doc": "Include reference-confidence records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-variants",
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
                            "input": "vcf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "vcf"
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
                            "input": "gvcf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "gvcf"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Request VCF or genome VCF output.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read polished FASTA, FASTQ with --qualities, or variant-only VCF with --vcf or --gvcf from stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#polish-directory",
      "class": "CommandLineTool",
      "label": "Polish a draft to a directory",
      "doc": "Polish a draft with coordinate-sorted alignments from compatible basecalls.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "polish"
      ],
      "inputs": [
        {
          "id": "aligned_bam",
          "label": "Indexed read alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the coordinate-sorted read alignments for this reference.\nValue: BAM accompanied by an HTS-compatible BAI or CSI index. Keep the index next to the BAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"aligned.bam\".",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "draft_reference",
          "label": "Draft assembly",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the same sequence names and coordinate lengths as the BAM.\nValue: The draft or reference in FASTA format; stage its matching .fai when available.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "infer_threads",
          "label": "Inference threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--infer-threads"
          },
          "doc": "Purpose: Set the workers used for model inference.\nValue: An integer thread count.\nIf omitted: The fixed linux/amd64 build displays 2 inference threads.\nConditions: A data or count-only path that skips inference does not use model workers.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infer-threads"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "bacteria",
          "label": "Bacterial polishing model selection",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--bacteria"
          },
          "doc": "Purpose: Request the release's polishing model selection for bacterial or plasmid consensus.\nValue: Enable the switch without a following value.\nIf omitted: Use the ordinary model resolution for the BAM's basecaller metadata.\nConditions: Requires a compatible prepared polishing model and input BAM.\nExample: Enable --bacteria.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bacteria"
          }
        },
        {
          "id": "qualities",
          "label": "Emit consensus quality scores",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--qualities"
          },
          "doc": "Purpose: Write per-base consensus qualities in FASTQ format.\nValue: Enable the switch without a following value.\nIf omitted: Write the ordinary consensus as FASTA.\nConditions: When writing variants to stdout, consensus is available alongside them only in directory mode.\nExample: Enable --qualities.",
          "taffish:cli": {
            "origin": "local",
            "long": "--qualities",
            "short": "-q"
          }
        },
        {
          "id": "vcf",
          "label": "Output variant sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--vcf"
          },
          "doc": "Purpose: Request polished variant sites in VCF format.\nValue: Enable the switch without a following value.\nIf omitted: Emit only the consensus unless another variant mode is chosen.\nConditions: Choose one of VCF and gVCF. With an output directory the consensus and variants.vcf can both be saved.\nExample: Enable --vcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vcf"
          }
        },
        {
          "id": "gvcf",
          "label": "Output genome VCF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--gvcf"
          },
          "doc": "Purpose: Include reference-confidence records in the variant output.\nValue: Enable the switch without a following value.\nIf omitted: Emit only the consensus unless another variant mode is chosen.\nConditions: Choose one of VCF and gVCF. The directory output name remains variants.vcf.\nExample: Enable --gvcf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gvcf"
          }
        },
        {
          "id": "ambig_ref",
          "label": "Consider ambiguous reference bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--ambig-ref"
          },
          "doc": "Purpose: Include ambiguous reference positions during variant decoding.\nValue: Enable the switch without a following value.\nIf omitted: Use the native treatment that excludes them from this optional decoding step.\nConditions: Applies when generating variant calls.\nExample: Enable --ambig-ref.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ambig-ref"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "draft_batchsize",
          "label": "Draft batch size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--draft-batchsize",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Group approximately this many draft bases for processing.\nValue: A positive integer size, optionally using the native size suffixes such as M.\nIf omitted: The native draft batch is 200M bases.\nConditions: The input draft can contain multiple contigs.\nExample: Use \"10M\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--draft-batchsize"
          }
        },
        {
          "id": "encoding_batchsize",
          "label": "Encoding batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--encoding-batchsize"
          },
          "doc": "Purpose: Choose how many windows to encode together.\nValue: An integer number of windows. Zero uses the thread count.\nIf omitted: Use the release default of 0.\nConditions: Controls input encoding independently of the inference batch.\nExample: Use 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--encoding-batchsize"
          }
        },
        {
          "id": "bam_chunk",
          "label": "BAM chunk span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--bam-chunk"
          },
          "doc": "Purpose: Set the span of reference or draft bases loaded from the BAM at once.\nValue: A positive integer number of reference bases.\nIf omitted: The displayed native span is 1000000 bases.\nConditions: Use an indexed, coordinate-sorted BAM whose dictionary agrees with the reference.\nExample: Use 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-chunk"
          }
        },
        {
          "id": "bam_subchunk",
          "label": "Parallel BAM subchunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--bam-subchunk"
          },
          "doc": "Purpose: Divide each draft chunk into smaller regions for parallel work.\nValue: A positive integer number of draft bases.\nIf omitted: Use 100000 bases.\nConditions: When the requested subchunk exceeds the outer chunk, the implementation can reduce it to the outer chunk size.\nExample: Use 10000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-subchunk"
          }
        },
        {
          "id": "no_fill_gaps",
          "label": "Keep uncovered segments separate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--no-fill-gaps"
          },
          "doc": "Purpose: Write supported consensus segments without filling the intervening gaps from the draft.\nValue: Enable the switch without a following value.\nIf omitted: Use the draft sequence to bridge gaps unless a fill character is chosen.\nConditions: Fragmented output can contain multiple records for one input contig.\nExample: Enable --no-fill-gaps.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-fill-gaps"
          }
        },
        {
          "id": "fill_char",
          "label": "Gap fill character",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--fill-char",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the character used when filling consensus gaps.\nValue: One character to use instead of copying the corresponding draft bases.\nIf omitted: Copy draft sequence at gaps under the ordinary filling policy.\nConditions: Relevant when gap filling is active.\nExample: Use \"N\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--fill-char"
          }
        },
        {
          "id": "regions",
          "label": "Regions to process",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to named intervals in the aligned reference.\nValue: One comma-separated string of htslib regions. Text intervals are one-based and inclusive.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"toy:101-280\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "rg",
          "label": "Read group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--RG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select reads from the indicated BAM read group.\nValue: An identifier from an @RG header record.\nIf omitted: Use the release's normal read-group selection and compatibility checks.\nConditions: Select a group whose basecalling metadata is suitable for the model.\nExample: Use \"run_demo\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--RG"
          }
        },
        {
          "id": "ignore_read_groups",
          "label": "Ignore read groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--ignore-read-groups"
          },
          "doc": "Purpose: Allow the release to process reads without selecting groups by their BAM read-group metadata.\nValue: Enable the switch without a following value.\nIf omitted: Apply ordinary read-group and model compatibility handling.\nConditions: Verify that mixing the supplied reads is appropriate for the selected model.\nExample: Enable --ignore-read-groups.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-read-groups"
          }
        },
        {
          "id": "tag_name",
          "label": "BAM tag to filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--tag-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the auxiliary tag considered when constructing alignment features.\nValue: A two-character BAM tag name.\nIf omitted: Do not select a user-specified filter tag.\nConditions: Use with the desired integer tag value. Dorado validates the length of a supplied tag name.\nExample: Use \"HP\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-name"
          }
        },
        {
          "id": "tag_value",
          "label": "BAM tag value",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--tag-value"
          },
          "doc": "Purpose: Select the integer value required by the feature-generation tag filter.\nValue: A native BAM integer tag value.\nIf omitted: The filter's displayed default value is 0.\nConditions: Specify the intended tag with --tag-name.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-value"
          }
        },
        {
          "id": "tag_keep_missing",
          "label": "Retain reads missing the tag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--tag-keep-missing"
          },
          "doc": "Purpose: Retain alignments missing the chosen filter tag.\nValue: Enable the switch without a following value.\nIf omitted: Leave the missing-tag policy to the model configuration.\nConditions: Relevant when filtering alignment tags.\nExample: Enable --tag-keep-missing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-keep-missing"
          }
        },
        {
          "id": "min_mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Exclude alignments below the selected mapping-quality threshold from model input.\nValue: An integer mapping quality.\nIf omitted: Use the model's configured cutoff.\nConditions: Applies to mapped input reads during feature generation.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "min_depth",
          "label": "Minimum read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "--min-depth"
          },
          "doc": "Purpose: Skip sites whose input depth is below this count.\nValue: An integer number of reads.\nIf omitted: The release displays a minimum of 0.\nConditions: A retained site still needs usable evidence for the selected model.\nExample: Use 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-depth"
          }
        },
        {
          "id": "pass_qual_filter",
          "label": "Variant PASS threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "--pass-qual-filter"
          },
          "doc": "Purpose: Choose the quality at which a reported variant passes the release's quality filter.\nValue: A numeric variant quality threshold.\nIf omitted: Use the displayed threshold of 3.\nConditions: Interpret the VCF FILTER and QUAL columns together.\nExample: Use 5.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pass-qual-filter"
          }
        },
        {
          "id": "model_override",
          "label": "Explicit inference model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 49,
            "prefix": "--model-override",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the model in this directory instead of resolving it from read metadata.\nValue: A prepared local model folder for the selected command.\nIf omitted: Resolve a compatible model using the BAM metadata and model cache.\nConditions: The native override bypasses compatibility checks. Match the actual basecaller model, chemistry and intended inference task.\nExample: Use \"polish-model\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-override"
          }
        },
        {
          "id": "regions_file",
          "label": "Regions from BED",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 50,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stage a file of intervals to process.\nValue: BED with zero-based, half-open coordinates.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read nested products under the result directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "Dorado writes consensus.fasta or consensus.fastq. Requesting VCF or gVCF also writes variants.vcf.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "Read nested products under the result directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout"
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
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "vcf"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-regions-regions-file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions_file"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "nonnegative-batch",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "batchsize"
              },
              "value": 0
            },
            "doc": "The release rejects a negative inference batch size.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batchsize"
              }
            }
          },
          {
            "key": "exclusive-vcf-gvcf",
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
                          "input": "vcf"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "vcf"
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
                          "input": "gvcf"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "gvcf"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Select one native variant output mode.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "positive-bam-chunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_chunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_chunk"
              }
            }
          },
          {
            "key": "positive-bam-subchunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_subchunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_subchunk"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "consensus",
            "label": "Produce polished sequence",
            "doc": "Supply a compatible indexed BAM and draft, plus prepared polishing resources. Read the resulting consensus records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "vcf"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a compatible indexed BAM and draft, plus prepared polishing resources. Read the resulting consensus records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "polished"
                  }
                ]
              },
              {
                "key": "qualities",
                "doc": "Retain per-base quality scores in FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "qualities"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-consensus",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "vcf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "vcf"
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
                              "input": "gvcf"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "gvcf"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                "doc": "Choose ordinary consensus output for this example.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "variants",
            "label": "Report differences from the draft",
            "doc": "With a named directory, variants and consensus are both returned. Stream output selects the variant report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "vcf"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "bacteria"
              },
              {
                "input": "qualities"
              },
              {
                "input": "gvcf"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "draft_batchsize"
              },
              {
                "input": "encoding_batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "bam_subchunk"
              },
              {
                "input": "no_fill_gaps"
              },
              {
                "input": "fill_char"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "vcf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With a named directory, variants and consensus are both returned. Stream output selects the variant report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "genome-vcf",
                "doc": "Include reference-confidence records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "gvcf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quality-filter",
                "doc": "Write consensus and variant calls to the selected directory. Set the variant quality filter, select CPU inference and keep the native VCF FILTER annotations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "polished"
                  },
                  {
                    "ref": {
                      "input": "vcf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ambig_ref"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pass_qual_filter"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "infer_threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-variants",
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
                            "input": "vcf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "vcf"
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
                            "input": "gvcf"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "gvcf"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Request VCF or genome VCF output.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read nested products under the result directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "Dorado writes consensus.fasta or consensus.fastq. Requesting VCF or gVCF also writes variants.vcf.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/polish/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/polish-batch-rejected/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#smallvar-stdout",
      "class": "CommandLineTool",
      "label": "Call small variants to stdout",
      "doc": "Call diploid small variants against the reference used for the input alignments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "smallvar"
      ],
      "inputs": [
        {
          "id": "aligned_bam",
          "label": "Indexed read alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the coordinate-sorted read alignments for this reference.\nValue: BAM accompanied by an HTS-compatible BAI or CSI index. Keep the index next to the BAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"aligned.bam\".",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "draft_reference",
          "label": "Reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the same sequence names and coordinate lengths as the BAM.\nValue: The draft or reference in FASTA format; stage its matching .fai when available.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "infer_threads",
          "label": "Inference threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--infer-threads"
          },
          "doc": "Purpose: Set the workers used for model inference.\nValue: An integer thread count.\nIf omitted: The fixed linux/amd64 build displays 2 inference threads.\nConditions: A data or count-only path that skips inference does not use model workers.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infer-threads"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "ambig_ref",
          "label": "Consider ambiguous reference bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--ambig-ref"
          },
          "doc": "Purpose: Include ambiguous reference positions during variant decoding.\nValue: Enable the switch without a following value.\nIf omitted: Use the native treatment that excludes them from this optional decoding step.\nConditions: Applies when generating variant calls.\nExample: Enable --ambig-ref.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ambig-ref"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "bam_chunk",
          "label": "BAM chunk span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--bam-chunk"
          },
          "doc": "Purpose: Set the span of reference or draft bases loaded from the BAM at once.\nValue: A positive integer number of reference bases.\nIf omitted: The displayed native span is 1000000 bases.\nConditions: Use an indexed, coordinate-sorted BAM whose dictionary agrees with the reference.\nExample: Use 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-chunk"
          }
        },
        {
          "id": "regions",
          "label": "Regions to process",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to named intervals in the aligned reference.\nValue: One comma-separated string of htslib regions. Text intervals are one-based and inclusive.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"toy:101-280\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "rg",
          "label": "Read group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--RG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select reads from the indicated BAM read group.\nValue: An identifier from an @RG header record.\nIf omitted: Use the release's normal read-group selection and compatibility checks.\nConditions: Select a group whose basecalling metadata is suitable for the model.\nExample: Use \"run_demo\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--RG"
          }
        },
        {
          "id": "ignore_read_groups",
          "label": "Ignore read groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--ignore-read-groups"
          },
          "doc": "Purpose: Allow the release to process reads without selecting groups by their BAM read-group metadata.\nValue: Enable the switch without a following value.\nIf omitted: Apply ordinary read-group and model compatibility handling.\nConditions: Verify that mixing the supplied reads is appropriate for the selected model.\nExample: Enable --ignore-read-groups.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-read-groups"
          }
        },
        {
          "id": "tag_name",
          "label": "BAM tag to filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--tag-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the auxiliary tag considered when constructing alignment features.\nValue: A two-character BAM tag name.\nIf omitted: Do not select a user-specified filter tag.\nConditions: Use with the desired integer tag value. Dorado validates the length of a supplied tag name.\nExample: Use \"HP\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-name"
          }
        },
        {
          "id": "tag_value",
          "label": "BAM tag value",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--tag-value"
          },
          "doc": "Purpose: Select the integer value required by the feature-generation tag filter.\nValue: A native BAM integer tag value.\nIf omitted: The filter's displayed default value is 0.\nConditions: Specify the intended tag with --tag-name.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-value"
          }
        },
        {
          "id": "tag_keep_missing",
          "label": "Retain reads missing the tag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--tag-keep-missing"
          },
          "doc": "Purpose: Retain alignments missing the chosen filter tag.\nValue: Enable the switch without a following value.\nIf omitted: Leave the missing-tag policy to the model configuration.\nConditions: Relevant when filtering alignment tags.\nExample: Enable --tag-keep-missing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-keep-missing"
          }
        },
        {
          "id": "min_mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Exclude alignments below the selected mapping-quality threshold from model input.\nValue: An integer mapping quality.\nIf omitted: Use the model's configured cutoff.\nConditions: Applies to mapped input reads during feature generation.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "min_depth",
          "label": "Minimum read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--min-depth"
          },
          "doc": "Purpose: Skip sites whose input depth is below this count.\nValue: An integer number of reads.\nIf omitted: The release displays a minimum of 0.\nConditions: A retained site still needs usable evidence for the selected model.\nExample: Use 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-depth"
          }
        },
        {
          "id": "pass_qual_filter",
          "label": "Variant PASS threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--pass-qual-filter"
          },
          "doc": "Purpose: Choose the quality at which a reported variant passes the release's quality filter.\nValue: A numeric variant quality threshold.\nIf omitted: Use the displayed threshold of 3.\nConditions: Interpret the VCF FILTER and QUAL columns together.\nExample: Use 5.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pass-qual-filter"
          }
        },
        {
          "id": "model_override",
          "label": "Explicit inference model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 39,
            "prefix": "--model-override",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the model in this directory instead of resolving it from read metadata.\nValue: A prepared local model folder for the selected command.\nIf omitted: Resolve a compatible model using the BAM metadata and model cache.\nConditions: The native override bypasses compatibility checks. Match the actual basecaller model, chemistry and intended inference task.\nExample: Use \"variant-model\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-override"
          }
        },
        {
          "id": "hp_tag",
          "label": "Use BAM haplotype tags",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--hp-tag"
          },
          "doc": "Purpose: Read existing haplotype assignments from HP tags in the input BAM.\nValue: Enable the switch without a following value.\nIf omitted: The ordinary phased mode calculates phasing itself.\nConditions: Choose one phasing route. Existing assignments must be present for this route.\nExample: Enable --hp-tag.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hp-tag"
          }
        },
        {
          "id": "unphased",
          "label": "Disable phasing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--unphased"
          },
          "doc": "Purpose: Generate calls without the phasing stage.\nValue: Enable the switch without a following value.\nIf omitted: Use the selected phasing mode.\nConditions: Cannot be selected together with --hp-tag.\nExample: Enable --unphased.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unphased"
          }
        },
        {
          "id": "candidate_filtering",
          "label": "Candidate-region filtering",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--candidate-filtering",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the model's choice of candidate-limited or dense inference.\nValue: One explicit text argument. true, 1, yes and on enable filtering. false, 0, no and off disable it. Input is case-insensitive.\nIf omitted: Keep the model-defined policy.\nConditions: This native option consumes a value, including when it is false.\nExample: Use \"false\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--candidate-filtering"
          }
        },
        {
          "id": "regions_file",
          "label": "Regions from BED",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stage a file of intervals to process.\nValue: BED with zero-based, half-open coordinates.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read variant calls and the VCF header on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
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
          "doc": "Read variant calls and the VCF header on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other input routes and modes have separate entries. Native options outside this particular form: --output-dir."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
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
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-regions-regions-file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions_file"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "nonnegative-batch",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "batchsize"
              },
              "value": 0
            },
            "doc": "The release rejects a negative inference batch size.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batchsize"
              }
            }
          },
          {
            "key": "exclusive-hp-tag-unphased",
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
                          "input": "hp_tag"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "hp_tag"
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
                          "input": "unphased"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "unphased"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Use the recorded HP tags or disable phasing; the two switches conflict.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "positive-bam-chunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_chunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_chunk"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "default",
            "label": "Call variants with native phasing",
            "doc": "Use compatible BAM read-group data, a matching reference and prepared model resources.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible BAM read-group data, a matching reference and prepared model resources.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-default",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "hp_tag"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "hp_tag"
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
                              "input": "unphased"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "unphased"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                "doc": "Leave explicit phasing overrides unset for the native phasing workflow.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "phasing",
            "label": "Use input phase labels or disable phasing",
            "doc": "Use HP-tagged alignments with --hp-tag; use --unphased to omit phasing.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "hp_tag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use HP-tagged alignments with --hp-tag; use --unphased to omit phasing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "hp_tag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "without-phasing",
                "doc": "Call on the specified reference interval without a phasing stage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "unphased"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": "toy:101-280"
                  },
                  {
                    "ref": {
                      "input": "candidate_filtering"
                    },
                    "value": "false"
                  }
                ]
              },
              {
                "key": "targeted-tags",
                "doc": "Disable phasing and restrict calls to a BED interval and the selected BAM group. Read the VCF quality and FILTER columns for the selected evidence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "rg"
                    },
                    "value": "run-demo_dna_r10.4.1_e8.2_400bps_hac@v5.2.0"
                  },
                  {
                    "ref": {
                      "input": "tag_name"
                    },
                    "value": "HP"
                  },
                  {
                    "ref": {
                      "input": "tag_value"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "min_depth"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "regions_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "intervals.bed"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "unphased"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pass_qual_filter"
                    },
                    "value": 4.0
                  },
                  {
                    "ref": {
                      "input": "tag_keep_missing"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-phasing",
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
                            "input": "hp_tag"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hp_tag"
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
                            "input": "unphased"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unphased"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Choose whether the task uses existing HP labels or disables phasing.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read variant calls and the VCF header on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
      "id": "#smallvar-directory",
      "class": "CommandLineTool",
      "label": "Call small variants to a directory",
      "doc": "Call diploid small variants against the reference used for the input alignments.",
      "baseCommand": [
        "taf-dorado",
        "dorado",
        "smallvar"
      ],
      "inputs": [
        {
          "id": "aligned_bam",
          "label": "Indexed read alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the coordinate-sorted read alignments for this reference.\nValue: BAM accompanied by an HTS-compatible BAI or CSI index. Keep the index next to the BAM.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"aligned.bam\".",
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            },
            {
              "pattern": "^.bai",
              "required": false
            },
            {
              "pattern": ".csi",
              "required": false
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "draft_reference",
          "label": "Reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the same sequence names and coordinate lengths as the BAM.\nValue: The draft or reference in FASTA format; stage its matching .fai when available.\nIf omitted: This form requires this input.\nConditions: The selected native task reads this path directly. Provide a readable local input.\nExample: Use \"reference.fasta\".",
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
        },
        {
          "id": "output_dir",
          "label": "Output directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 22,
            "prefix": "--output-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the named products under this directory and retain its nested files.\nValue: A writable directory name relative to the job working directory.\nIf omitted: For stream-capable commands the main output ordinarily goes to stdout. The demux command requires an output root.\nConditions: Use a separate destination for each result set. The filename layout can depend on run metadata, barcode and file format.\nExample: Use \"results\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-dir",
            "short": "-o"
          }
        },
        {
          "id": "threads",
          "label": "Processing threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set the worker count for this command's processing and output work.\nValue: An integer thread count. Zero lets the program choose from the machine's resources.\nIf omitted: Dorado uses its implementation's automatic worker allocation.\nConditions: The native command can divide this total among reading, processing and writing.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          }
        },
        {
          "id": "infer_threads",
          "label": "Inference threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--infer-threads"
          },
          "doc": "Purpose: Set the workers used for model inference.\nValue: An integer thread count.\nIf omitted: The fixed linux/amd64 build displays 2 inference threads.\nConditions: A data or count-only path that skips inference does not use model workers.\nExample: Use 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--infer-threads"
          }
        },
        {
          "id": "device",
          "label": "Compute device",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--device",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the processor that will perform inference.\nValue: Use auto, cpu, cuda:all or a CUDA device list such as cuda:0,1.\nIf omitted: The release uses auto to select available hardware.\nConditions: CUDA selections require suitable NVIDIA hardware and a runtime exposing it. A device setting supplies no model files.\nExample: Use \"cpu\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--device",
            "short": "-x"
          }
        },
        {
          "id": "verbose",
          "label": "Detailed progress",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Increase the detail of diagnostic messages on stderr.\nValue: Enable the switch without a following value.\nIf omitted: Use the command's ordinary logging level.\nConditions: One selection emits one flag. The native CLI accepts repeated flags for additional detail.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "models_directory",
          "label": "Local model cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--models-directory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Let the model resolver look for matching model directories in this location.\nValue: A directory of prepared models with their release names and complete contents.\nIf omitted: Basecalling, duplex and resource resolution use their native search order. This release's basecaller and duplex display the current directory as the default.\nConditions: For an offline run, prepare every model that the selected input and options require. A native download into this location needs write access.\nExample: Use \"dorado-models\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--models-directory"
          }
        },
        {
          "id": "ambig_ref",
          "label": "Consider ambiguous reference bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--ambig-ref"
          },
          "doc": "Purpose: Include ambiguous reference positions during variant decoding.\nValue: Enable the switch without a following value.\nIf omitted: Use the native treatment that excludes them from this optional decoding step.\nConditions: Applies when generating variant calls.\nExample: Enable --ambig-ref.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ambig-ref"
          }
        },
        {
          "id": "batchsize",
          "label": "Inference batch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--batchsize"
          },
          "doc": "Purpose: Set how many chunks or model items are processed in a batch.\nValue: An integer batch size. Zero requests native automatic handling.\nIf omitted: This release displays 0 and selects a suitable batch at runtime.\nConditions: The usable size depends on the chosen model and device.\nExample: Use 16.",
          "taffish:cli": {
            "origin": "local",
            "long": "--batchsize",
            "short": "-b"
          }
        },
        {
          "id": "bam_chunk",
          "label": "BAM chunk span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--bam-chunk"
          },
          "doc": "Purpose: Set the span of reference or draft bases loaded from the BAM at once.\nValue: A positive integer number of reference bases.\nIf omitted: The displayed native span is 1000000 bases.\nConditions: Use an indexed, coordinate-sorted BAM whose dictionary agrees with the reference.\nExample: Use 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam-chunk"
          }
        },
        {
          "id": "regions",
          "label": "Regions to process",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to named intervals in the aligned reference.\nValue: One comma-separated string of htslib regions. Text intervals are one-based and inclusive.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"toy:101-280\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        },
        {
          "id": "rg",
          "label": "Read group",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--RG",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select reads from the indicated BAM read group.\nValue: An identifier from an @RG header record.\nIf omitted: Use the release's normal read-group selection and compatibility checks.\nConditions: Select a group whose basecalling metadata is suitable for the model.\nExample: Use \"run_demo\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--RG"
          }
        },
        {
          "id": "ignore_read_groups",
          "label": "Ignore read groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--ignore-read-groups"
          },
          "doc": "Purpose: Allow the release to process reads without selecting groups by their BAM read-group metadata.\nValue: Enable the switch without a following value.\nIf omitted: Apply ordinary read-group and model compatibility handling.\nConditions: Verify that mixing the supplied reads is appropriate for the selected model.\nExample: Enable --ignore-read-groups.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-read-groups"
          }
        },
        {
          "id": "tag_name",
          "label": "BAM tag to filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--tag-name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the auxiliary tag considered when constructing alignment features.\nValue: A two-character BAM tag name.\nIf omitted: Do not select a user-specified filter tag.\nConditions: Use with the desired integer tag value. Dorado validates the length of a supplied tag name.\nExample: Use \"HP\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-name"
          }
        },
        {
          "id": "tag_value",
          "label": "BAM tag value",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--tag-value"
          },
          "doc": "Purpose: Select the integer value required by the feature-generation tag filter.\nValue: A native BAM integer tag value.\nIf omitted: The filter's displayed default value is 0.\nConditions: Specify the intended tag with --tag-name.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-value"
          }
        },
        {
          "id": "tag_keep_missing",
          "label": "Retain reads missing the tag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--tag-keep-missing"
          },
          "doc": "Purpose: Retain alignments missing the chosen filter tag.\nValue: Enable the switch without a following value.\nIf omitted: Leave the missing-tag policy to the model configuration.\nConditions: Relevant when filtering alignment tags.\nExample: Enable --tag-keep-missing.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tag-keep-missing"
          }
        },
        {
          "id": "min_mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Exclude alignments below the selected mapping-quality threshold from model input.\nValue: An integer mapping quality.\nIf omitted: Use the model's configured cutoff.\nConditions: Applies to mapped input reads during feature generation.\nExample: Use 10.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "min_depth",
          "label": "Minimum read depth",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--min-depth"
          },
          "doc": "Purpose: Skip sites whose input depth is below this count.\nValue: An integer number of reads.\nIf omitted: The release displays a minimum of 0.\nConditions: A retained site still needs usable evidence for the selected model.\nExample: Use 3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-depth"
          }
        },
        {
          "id": "pass_qual_filter",
          "label": "Variant PASS threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--pass-qual-filter"
          },
          "doc": "Purpose: Choose the quality at which a reported variant passes the release's quality filter.\nValue: A numeric variant quality threshold.\nIf omitted: Use the displayed threshold of 3.\nConditions: Interpret the VCF FILTER and QUAL columns together.\nExample: Use 5.0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pass-qual-filter"
          }
        },
        {
          "id": "model_override",
          "label": "Explicit inference model",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--model-override",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the model in this directory instead of resolving it from read metadata.\nValue: A prepared local model folder for the selected command.\nIf omitted: Resolve a compatible model using the BAM metadata and model cache.\nConditions: The native override bypasses compatibility checks. Match the actual basecaller model, chemistry and intended inference task.\nExample: Use \"variant-model\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--model-override"
          }
        },
        {
          "id": "hp_tag",
          "label": "Use BAM haplotype tags",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--hp-tag"
          },
          "doc": "Purpose: Read existing haplotype assignments from HP tags in the input BAM.\nValue: Enable the switch without a following value.\nIf omitted: The ordinary phased mode calculates phasing itself.\nConditions: Choose one phasing route. Existing assignments must be present for this route.\nExample: Enable --hp-tag.",
          "taffish:cli": {
            "origin": "local",
            "long": "--hp-tag"
          }
        },
        {
          "id": "unphased",
          "label": "Disable phasing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--unphased"
          },
          "doc": "Purpose: Generate calls without the phasing stage.\nValue: Enable the switch without a following value.\nIf omitted: Use the selected phasing mode.\nConditions: Cannot be selected together with --hp-tag.\nExample: Enable --unphased.",
          "taffish:cli": {
            "origin": "local",
            "long": "--unphased"
          }
        },
        {
          "id": "candidate_filtering",
          "label": "Candidate-region filtering",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--candidate-filtering",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override the model's choice of candidate-limited or dense inference.\nValue: One explicit text argument. true, 1, yes and on enable filtering. false, 0, no and off disable it. Input is case-insensitive.\nIf omitted: Keep the model-defined policy.\nConditions: This native option consumes a value, including when it is false.\nExample: Use \"false\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--candidate-filtering"
          }
        },
        {
          "id": "regions_file",
          "label": "Regions from BED",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 44,
            "prefix": "--regions",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stage a file of intervals to process.\nValue: BED with zero-based, half-open coordinates.\nIf omitted: Use all eligible input regions.\nConditions: A separate path form stages a BED file with zero-based, half-open intervals. Supply one representation.\nExample: Use \"intervals.bed\".",
          "taffish:cli": {
            "origin": "local",
            "long": "--regions"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read nested products under the result directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "result_directory",
          "type": "Directory",
          "label": "Result directory",
          "doc": "The directory contains variants.vcf and processed_regions.bed. Inspect both records and processed intervals.",
          "outputBinding": {
            "glob": "$(inputs.output_dir)"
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
          "doc": "Read nested products under the result directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output."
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
          "date": "2026-12-01",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout"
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
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "exclusive-regions-regions-file",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "regions_file"
                    }
                  }
                ]
              }
            },
            "doc": "Select at most one of these two inputs.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "nonnegative-batch",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "batchsize"
              },
              "value": 0
            },
            "doc": "The release rejects a negative inference batch size.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batchsize"
              }
            }
          },
          {
            "key": "exclusive-hp-tag-unphased",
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
                          "input": "hp_tag"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "hp_tag"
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
                          "input": "unphased"
                        }
                      },
                      {
                        "op": "eq",
                        "ref": {
                          "input": "unphased"
                        },
                        "value": true
                      }
                    ]
                  }
                ]
              }
            },
            "doc": "Use the recorded HP tags or disable phasing; the two switches conflict.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "positive-bam-chunk",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "bam_chunk"
              },
              "value": 0
            },
            "doc": "The release requires a positive span in bases.",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bam_chunk"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "default",
            "label": "Call variants with native phasing",
            "doc": "Use compatible BAM read-group data, a matching reference and prepared model resources.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use compatible BAM read-group data, a matching reference and prepared model resources.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-default",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "any",
                    "args": [
                      {
                        "op": "all",
                        "args": [
                          {
                            "op": "defined",
                            "ref": {
                              "input": "hp_tag"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "hp_tag"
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
                              "input": "unphased"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "unphased"
                            },
                            "value": true
                          }
                        ]
                      }
                    ]
                  }
                },
                "doc": "Leave explicit phasing overrides unset for the native phasing workflow.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "phasing",
            "label": "Use input phase labels or disable phasing",
            "doc": "Use HP-tagged alignments with --hp-tag; use --unphased to omit phasing.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "hp_tag"
              },
              {
                "input": "threads"
              },
              {
                "input": "infer_threads"
              },
              {
                "input": "device"
              },
              {
                "input": "verbose"
              },
              {
                "input": "ambig_ref"
              },
              {
                "input": "batchsize"
              },
              {
                "input": "bam_chunk"
              },
              {
                "input": "regions"
              },
              {
                "input": "rg"
              },
              {
                "input": "ignore_read_groups"
              },
              {
                "input": "tag_name"
              },
              {
                "input": "tag_value"
              },
              {
                "input": "tag_keep_missing"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "min_depth"
              },
              {
                "input": "pass_qual_filter"
              },
              {
                "input": "model_override"
              },
              {
                "input": "unphased"
              },
              {
                "input": "candidate_filtering"
              },
              {
                "input": "regions_file"
              }
            ],
            "common": [
              {
                "input": "aligned_bam"
              },
              {
                "input": "draft_reference"
              },
              {
                "input": "models_directory"
              },
              {
                "input": "output_dir"
              },
              {
                "input": "hp_tag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use HP-tagged alignments with --hp-tag; use --unphased to omit phasing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  },
                  {
                    "ref": {
                      "input": "hp_tag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "without-phasing",
                "doc": "Call on the specified reference interval without a phasing stage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "models_directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "dorado-models"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "calls"
                  },
                  {
                    "ref": {
                      "input": "unphased"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": "toy:101-280"
                  },
                  {
                    "ref": {
                      "input": "candidate_filtering"
                    },
                    "value": "false"
                  }
                ]
              },
              {
                "key": "dense",
                "doc": "Use a compatible explicit variant model, retain input HP tags, and run dense inference by passing the literal value off.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "aligned_bam"
                    },
                    "value": {
                      "class": "File",
                      "location": "aligned.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "draft_reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "model_override"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "variant-model"
                    }
                  },
                  {
                    "ref": {
                      "input": "hp_tag"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "candidate_filtering"
                    },
                    "value": "off"
                  },
                  {
                    "ref": {
                      "input": "bam_chunk"
                    },
                    "value": 3000
                  },
                  {
                    "ref": {
                      "input": "batchsize"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "infer_threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "device"
                    },
                    "value": "cpu"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output_dir"
                    },
                    "value": "dense-calls"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "choose-phasing",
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
                            "input": "hp_tag"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "hp_tag"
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
                            "input": "unphased"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "unphased"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Choose whether the task uses existing HP labels or disables phasing.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
                  "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "directory"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read nested products under the result directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics, progress and rejection reasons in capture.stderr. Check the native exit status together with the declared output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          },
          {
            "key": "directory",
            "label": "Result directory",
            "doc": "The directory contains variants.vcf and processed_regions.bed. Inspect both records and processed intervals.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-help-01/smallvar/stdout",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/source-01/result.json",
              "../../../../../../logs/bio/tools/dorado/2.0.1-r1/rev-1/native-comparisons-01/smallvar-phase-conflict/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "complete",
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
