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
  "taffish:entryBasis": "The released TAFFISH package wraps mkdssp 4.6.1. The entries describe the host queries, the native help and version queries, and the two actual destinations of the native coordinate report.",
  "taffish:app": {
    "repository": "https://github.com/taffish/dssp",
    "name": "dssp",
    "version": "4.6.1-r1",
    "command": "taf-dssp"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a DSSP task",
      "doc": "Read the TAFFISH package help. Choose the data-file form for a named result, the standard-output form to stream annotation, or one of the help and version queries.",
      "baseCommand": [
        "taf-dssp",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Package help text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read any wrapper diagnostics in capture.stderr.",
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
          "doc": "Package help text."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read any wrapper diagnostics in capture.stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the TAFFISH package help. Choose the data-file form for a named result, the standard-output form to stream annotation, or one of the help and version queries."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
          "date": "2026-12-02"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-default",
            "#help",
            "#version",
            "#stdout",
            "#file",
            "#trace-stdout",
            "#trace-file"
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
            "label": "Choose a DSSP task",
            "doc": "Read the TAFFISH package help. Choose the data-file form for a named result, the standard-output form to stream annotation, or one of the help and version queries.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the TAFFISH package help. Choose the data-file form for a named result, the standard-output form to stream annotation, or one of the help and version queries.",
                "completeness": "complete",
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
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Package help text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read any wrapper diagnostics in capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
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
      "label": "Read the TAFFISH packaging version",
      "doc": "Display the complete packaging version, command identity and repository. The native version query provides library details.",
      "baseCommand": [
        "taf-dssp",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "TAFFISH wrapper version and identity.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read any wrapper diagnostics in capture.stderr.",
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
          "doc": "TAFFISH wrapper version and identity."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read any wrapper diagnostics in capture.stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Display the complete packaging version, command identity and repository. The native version query provides library details."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
          "date": "2026-12-02"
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
            "label": "Read the TAFFISH packaging version",
            "doc": "Display the complete packaging version, command identity and repository. The native version query provides library details.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the complete packaging version, command identity and repository. The native version query provides library details.",
                "completeness": "complete",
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
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "TAFFISH wrapper version and identity.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read any wrapper diagnostics in capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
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
      "id": "#compile-default",
      "class": "CommandLineTool",
      "label": "Inspect the default wrapper command",
      "doc": "Read the compiled backend command for the default mkdssp entry. This query takes no coordinates.",
      "baseCommand": [
        "taf-dssp",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Compiled wrapper text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read any wrapper diagnostics in capture.stderr.",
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
          "doc": "Compiled wrapper text."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read any wrapper diagnostics in capture.stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the compiled backend command for the default mkdssp entry. This query takes no coordinates."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
          "date": "2026-12-02"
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
            "label": "Inspect the default wrapper command",
            "doc": "Read the compiled backend command for the default mkdssp entry. This query takes no coordinates.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the compiled backend command for the default mkdssp entry. This query takes no coordinates.",
                "completeness": "complete",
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
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Compiled wrapper text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read any wrapper diagnostics in capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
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
      "id": "#help",
      "class": "CommandLineTool",
      "label": "Read mkdssp options",
      "doc": "Read the installed mkdssp help on stderr. The native aliases are -h and --help. The wrapper also accepts taf-dssp -- --help. No coordinates are needed.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the native usage and options in capture.stderr.",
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
          "doc": "The native help query leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the native usage and options in capture.stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the installed mkdssp help on stderr. The native aliases are -h and --help. The wrapper also accepts taf-dssp -- --help. No coordinates are needed."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/result.json",
          "date": "2026-12-02"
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
            "label": "Read mkdssp options",
            "doc": "Read the installed mkdssp help on stderr. The native aliases are -h and --help. The wrapper also accepts taf-dssp -- --help. No coordinates are needed.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no input data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the installed mkdssp help on stderr. The native aliases are -h and --help. The wrapper also accepts taf-dssp -- --help. No coordinates are needed.",
                "completeness": "complete",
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
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native help query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the native usage and options in capture.stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/src/main.taf"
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
      "id": "#version",
      "class": "CommandLineTool",
      "label": "Read mkdssp and library versions",
      "doc": "Query the program and optionally its linked library versions without supplying coordinates.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp",
        "--version"
      ],
      "inputs": [
        {
          "id": "verbose",
          "label": "Show library versions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Include the CIF and DSSP library versions with mkdssp's version.\nValue: Enable the switch, also spelled -v.\nIf omitted: Print mkdssp version 4.6.1 alone.\nConditions: Use with the native version query. Bare taf-dssp -v reports the packaging version.\nExample: Enabling the switch reports libcifpp 10.0.2 and libdssp 4.6.1 on the fixed ARM64 image.",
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
          "doc": "Program version and, on request, library and build details.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Any version query diagnostics.",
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
          "doc": "Program version and, on request, library and build details."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Any version query diagnostics."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read both native version outputs on Linux ARM64."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/result.json",
          "date": "2026-12-02"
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
                "input": "verbose"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "program",
            "label": "Read the program version",
            "doc": "Leave the details switch off and read the mkdssp version on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "verbose"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Leave the details switch off and read the mkdssp version on stdout.",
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
                "key": "select-program",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "verbose"
                    }
                  }
                },
                "doc": "Leave --verbose off to display just the program version. Choose the library-versions task for the additional details.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
            ]
          },
          {
            "key": "libraries",
            "label": "Read the linked library versions",
            "doc": "Enable verbose and read all version lines on stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable verbose and read all version lines on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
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
                "key": "select-libraries",
                "severity": "error",
                "assert": {
                  "op": "emitted",
                  "ref": {
                    "input": "verbose"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Program version and, on request, library and build details.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Any version query diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/verbose-version.stdout",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#stdout",
      "class": "CommandLineTool",
      "label": "Write a structure report to stdout",
      "doc": "Label an atomic coordinate file and write its report to the standard output stream. Use the explicit mkdssp command for file-first invocations. The 1CBS examples are the upstream program's packaged human structure fixture. A run can print a PDB parser warning and still write valid assignments.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp"
      ],
      "inputs": [
        {
          "id": "output_format",
          "label": "Report format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mmcif",
                "dssp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-format"
          },
          "doc": "Purpose: Select the annotated mmCIF document or the classic fixed-column DSSP report.\nValue: mmcif annotates the coordinate data with structured categories. dssp writes a residue table and summary in legacy fixed columns.\nIf omitted: For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF.\nConditions: An explicit format overrides the output suffix. Classic output rejects a pdb_strand_id longer than one character or a pdb_seq_num above 99999 with exit 2. Choose mmcif to retain larger identifiers.\nExample: dssp writes a classic report to stdout when the output operand is omitted.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format"
          },
          "taffish:nativeDefault": {
            "doc": "For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF."
          }
        },
        {
          "id": "min_pp_stretch",
          "label": "Minimum polyproline-II stretch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--min-pp-stretch"
          },
          "doc": "Purpose: Set the consecutive-residue criterion used to assign left-handed polyproline-II helices.\nValue: Use the integer 2 or 3. These are the two cases implemented by this release.\nIf omitted: The native default is 3.\nConditions: The option applies to either report format. On the released 1CBS fixture, 1 and 4 stopped with Unsupported stretch length.\nExample: 2 yielded six P assignments in the 1CBS residue table, in four HELX_LH_PP_P segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-pp-stretch"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is 3."
          }
        },
        {
          "id": "write_other",
          "label": "Include loop segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--write-other"
          },
          "doc": "Purpose: Include stretches classified as loop in mmCIF's standard secondary-structure ranges.\nValue: Enable the switch to add ranges with conf_type_id OTHER in _struct_conf.\nIf omitted: Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary.\nConditions: This flag affects mmCIF segment annotation. It made no change to the classic residue table.\nExample: Enable to include the twelve OTHER ranges found with the default stretch criterion on 1CBS.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write-other"
          },
          "taffish:nativeDefault": {
            "doc": "Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary."
          }
        },
        {
          "id": "no_dssp_categories",
          "label": "Omit DSSP-specific mmCIF categories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-dssp-categories"
          },
          "doc": "Purpose: Write the standard mmCIF secondary-structure annotation without the additional DSSP tables.\nValue: Enable to suppress categories such as _dssp_struct_summary and _dssp_statistics.\nIf omitted: The annotated mmCIF includes DSSP-specific categories alongside the standard annotation.\nConditions: The standard _struct_conf remains. An accessibility calculation combined with this switch has no per-residue DSSP accessibility column in the result. Classic output uses its own fixed columns.\nExample: Enable for a standards-only mmCIF that still lists the 1CBS secondary-structure segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-dssp-categories"
          },
          "taffish:nativeDefault": {
            "doc": "The annotated mmCIF includes DSSP-specific categories alongside the standard annotation."
          }
        },
        {
          "id": "calculate_accessibility",
          "label": "Calculate solvent-accessible surface",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--calculate-accessibility"
          },
          "doc": "Purpose: Calculate solvent-accessible surface area when producing annotated mmCIF.\nValue: Enable the switch to request the surface calculation. Read the per-residue area and the protein total in square angstroms.\nIf omitted: mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically.\nConditions: In full mmCIF read _dssp_struct_summary.accessibility and _dssp_statistics.accessible_surface_of_protein. A missing value is distinct from zero. Suppressing the DSSP categories removes these fields from the output.\nExample: The released 1CBS fixture yielded 137 numeric residue values and a total of 7905.01 square angstroms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--calculate-accessibility"
          },
          "taffish:nativeDefault": {
            "doc": "mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically."
          }
        },
        {
          "id": "mmcif_dictionary",
          "label": "mmCIF validation dictionary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--mmcif-dictionary",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Override the mmcif_pdbx.dic dictionary used to interpret coordinate records.\nValue: Supply a readable mmCIF dictionary File. The native CLI needs a directory component in the path, such as ./reference/dict.dic or an absolute path.\nIf omitted: The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary.\nConditions: This is the base mmCIF dictionary. A bare dictionary filename failed during parent-directory resolution. The separate --components and --extra-compounds switches mentioned in the upstream manual were rejected by this executable.\nExample: dict.dic in the dictionary example is a copy of the fixed image's mmcif_pdbx.dic, staged with an absolute file path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmcif-dictionary"
          },
          "taffish:nativeDefault": {
            "doc": "The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary."
          }
        },
        {
          "id": "verbose",
          "label": "Verbose messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request one level of native progress and diagnostics.\nValue: Enable the switch, also spelled -v.\nIf omitted: Run with default verbosity.\nConditions: For repeated verbosity select a trace entry. At two increments component messages enter stdout. Quiet has precedence.\nExample: Enable to log the coordinate loading and assignment stages on stderr.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          },
          "taffish:nativeDefault": {
            "doc": "Run with default verbosity."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce diagnostic detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Ask the native program to reduce its diagnostic verbosity during analysis.\nValue: Enable this switch without an argument.\nIf omitted: The native verbosity level follows the number of --verbose or -v occurrences, starting at zero.\nConditions: Quiet overrides verbose, but some library paths still print progress to stderr. The fixed fixture emitted four progress lines in quiet mode.\nExample: Enable with a named output to examine the resulting short stderr log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          },
          "taffish:nativeDefault": {
            "doc": "The native verbosity level follows the number of --verbose or -v occurrences, starting at zero."
          }
        },
        {
          "id": "debug",
          "label": "Hidden parser debug level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--debug"
          },
          "doc": "Purpose: Set the integer accepted by the release's hidden debug option.\nValue: Supply an integer with --debug or -d. The option is declared in this version's CLI source and omitted from its normal help.\nIf omitted: The parser receives no debug level.\nConditions: The mkdssp implementation does not consult this value after parsing. Both spellings at level 2 produced the baseline annotation on 1CBS. Use verbose for diagnostics with a demonstrated effect.\nExample: 2 checks the accepted hidden flag against the unmodified 1CBS output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The parser receives no debug level."
          }
        },
        {
          "id": "coordinates",
          "label": "Protein coordinate file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read experimentally determined or modeled atomic coordinates for secondary-structure assignment.\nValue: Supply one mmCIF or PDB coordinate file, optionally gzip compressed. A sequence-only file does not provide atom positions.\nIf omitted: mkdssp prints usage on stderr and exits 1 without an input operand.\nConditions: Use a readable named file. For a source basename containing spaces, the reference cwltool runner needs --relax-path-checks when staging input. A dash with piped data did not supply coordinates. This program uses the first data block and model number 1. It can print a warning while trying mmCIF before successfully reading PDB.\nExample: 1cbs.cif.gz is the released human cellular retinoic acid binding protein fixture."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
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
          "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Inspected coordinate data, residue assignments, output bytes and diagnostics using the fixed ARM64 executable and upstream 1CBS fixture."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
          "date": "2026-12-02"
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
            "key": "coordinates",
            "label": "Input and result",
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              }
            ]
          },
          {
            "key": "assignment",
            "label": "Assignment and annotation",
            "inputs": [
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              }
            ]
          },
          {
            "key": "messages",
            "label": "Diagnostic output",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "supported-stretch",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "This implementation supports stretch lengths 2 and 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_pp_stretch"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "annotate",
            "label": "Stream annotated mmCIF",
            "doc": "Pass a named coordinate file without an output operand. Read the complete mmCIF document from capture.stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass a named coordinate file without an output operand. Read the complete mmCIF document from capture.stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  }
                ]
              },
              {
                "key": "pdb",
                "doc": "Convert PDB coordinates and capture the initial format warning separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.pdb"
                    }
                  }
                ]
              },
              {
                "key": "explicit",
                "doc": "Choose mmCIF explicitly and use the packaged fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "min_pp_stretch"
                    },
                    "value": 3
                  }
                ]
              },
              {
                "key": "model-one",
                "doc": "Annotate the first model of a two-model coordinate file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "two-models.cif"
                    }
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Exercise the accepted hidden debug level on the reference input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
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
                              "input": "output_format"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "output_format"
                          },
                          "value": "mmcif"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "classic",
            "label": "Stream a classic DSSP report",
            "doc": "Force dssp format. Read fixed-column assignments, per-residue ACC and the protein surface total. The format has limits on chain names and residue numbers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Force dssp format. Read fixed-column assignments, per-residue ACC and the protein surface total. The format has limits on chain names and residue numbers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
                  }
                ]
              },
              {
                "key": "mmcif-input",
                "doc": "Read compressed mmCIF and emit the legacy residue table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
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
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "output_format"
                      },
                      "value": "dssp"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "surface",
            "label": "Calculate and report mmCIF accessibility",
            "doc": "Choose full mmCIF and request solvent-accessible surface. Read the per-residue numeric values and the protein total. Classic output has accessibility by default.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "calculate_accessibility"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose full mmCIF and request solvent-accessible surface. Read the per-residue numeric values and the protein total. Classic output has accessibility by default.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "pdb1cbs.ent.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "calculate_accessibility"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-surface",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "output_format"
                          },
                          "value": "mmcif"
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "calculate_accessibility"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "no_dssp_categories"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report. In mmCIF, _struct_conf lists assignment segments with start and end identifiers. _dssp_struct_summary contains one row per residue when DSSP categories are enabled. Full mmCIF with accessibility requested records square angstroms per residue in _dssp_struct_summary.accessibility and the total in _dssp_statistics.accessible_surface_of_protein. Classic DSSP gives individual residues below the RESIDUE AA STRUCTURE header, a blank structure code for a loop, the per-residue ACC column and a protein surface total.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The rules cover the two stretch lengths and the requested destination. Filesystem permissions, coordinates and the classic report's identifier limits are checked by the native program."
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
      "id": "#file",
      "class": "CommandLineTool",
      "label": "Write a named structure report",
      "doc": "Label an atomic coordinate file and save the result in a named file. Use the explicit mkdssp command for file-first invocations. The 1CBS examples are the upstream program's packaged human structure fixture. A run can print a PDB parser warning and still write valid assignments.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp"
      ],
      "inputs": [
        {
          "id": "output_format",
          "label": "Report format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mmcif",
                "dssp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-format"
          },
          "doc": "Purpose: Select the annotated mmCIF document or the classic fixed-column DSSP report.\nValue: mmcif annotates the coordinate data with structured categories. dssp writes a residue table and summary in legacy fixed columns.\nIf omitted: For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF.\nConditions: An explicit format overrides the output suffix. Classic output rejects a pdb_strand_id longer than one character or a pdb_seq_num above 99999 with exit 2. Choose mmcif to retain larger identifiers.\nExample: dssp writes a classic report to stdout when the output operand is omitted.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format"
          },
          "taffish:nativeDefault": {
            "doc": "For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF."
          }
        },
        {
          "id": "min_pp_stretch",
          "label": "Minimum polyproline-II stretch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--min-pp-stretch"
          },
          "doc": "Purpose: Set the consecutive-residue criterion used to assign left-handed polyproline-II helices.\nValue: Use the integer 2 or 3. These are the two cases implemented by this release.\nIf omitted: The native default is 3.\nConditions: The option applies to either report format. On the released 1CBS fixture, 1 and 4 stopped with Unsupported stretch length.\nExample: 2 yielded six P assignments in the 1CBS residue table, in four HELX_LH_PP_P segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-pp-stretch"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is 3."
          }
        },
        {
          "id": "write_other",
          "label": "Include loop segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--write-other"
          },
          "doc": "Purpose: Include stretches classified as loop in mmCIF's standard secondary-structure ranges.\nValue: Enable the switch to add ranges with conf_type_id OTHER in _struct_conf.\nIf omitted: Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary.\nConditions: This flag affects mmCIF segment annotation. It made no change to the classic residue table.\nExample: Enable to include the twelve OTHER ranges found with the default stretch criterion on 1CBS.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write-other"
          },
          "taffish:nativeDefault": {
            "doc": "Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary."
          }
        },
        {
          "id": "no_dssp_categories",
          "label": "Omit DSSP-specific mmCIF categories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-dssp-categories"
          },
          "doc": "Purpose: Write the standard mmCIF secondary-structure annotation without the additional DSSP tables.\nValue: Enable to suppress categories such as _dssp_struct_summary and _dssp_statistics.\nIf omitted: The annotated mmCIF includes DSSP-specific categories alongside the standard annotation.\nConditions: The standard _struct_conf remains. An accessibility calculation combined with this switch has no per-residue DSSP accessibility column in the result. Classic output uses its own fixed columns.\nExample: Enable for a standards-only mmCIF that still lists the 1CBS secondary-structure segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-dssp-categories"
          },
          "taffish:nativeDefault": {
            "doc": "The annotated mmCIF includes DSSP-specific categories alongside the standard annotation."
          }
        },
        {
          "id": "calculate_accessibility",
          "label": "Calculate solvent-accessible surface",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--calculate-accessibility"
          },
          "doc": "Purpose: Calculate solvent-accessible surface area when producing annotated mmCIF.\nValue: Enable the switch to request the surface calculation. Read the per-residue area and the protein total in square angstroms.\nIf omitted: mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically.\nConditions: In full mmCIF read _dssp_struct_summary.accessibility and _dssp_statistics.accessible_surface_of_protein. A missing value is distinct from zero. Suppressing the DSSP categories removes these fields from the output.\nExample: The released 1CBS fixture yielded 137 numeric residue values and a total of 7905.01 square angstroms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--calculate-accessibility"
          },
          "taffish:nativeDefault": {
            "doc": "mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically."
          }
        },
        {
          "id": "mmcif_dictionary",
          "label": "mmCIF validation dictionary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--mmcif-dictionary",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Override the mmcif_pdbx.dic dictionary used to interpret coordinate records.\nValue: Supply a readable mmCIF dictionary File. The native CLI needs a directory component in the path, such as ./reference/dict.dic or an absolute path.\nIf omitted: The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary.\nConditions: This is the base mmCIF dictionary. A bare dictionary filename failed during parent-directory resolution. The separate --components and --extra-compounds switches mentioned in the upstream manual were rejected by this executable.\nExample: dict.dic in the dictionary example is a copy of the fixed image's mmcif_pdbx.dic, staged with an absolute file path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmcif-dictionary"
          },
          "taffish:nativeDefault": {
            "doc": "The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary."
          }
        },
        {
          "id": "verbose",
          "label": "Verbose messages",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Request one level of native progress and diagnostics.\nValue: Enable the switch, also spelled -v.\nIf omitted: Run with default verbosity.\nConditions: For repeated verbosity select a trace entry. At two increments component messages enter stdout. Quiet has precedence.\nExample: Enable to log the coordinate loading and assignment stages on stderr.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          },
          "taffish:nativeDefault": {
            "doc": "Run with default verbosity."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce diagnostic detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Ask the native program to reduce its diagnostic verbosity during analysis.\nValue: Enable this switch without an argument.\nIf omitted: The native verbosity level follows the number of --verbose or -v occurrences, starting at zero.\nConditions: Quiet overrides verbose, but some library paths still print progress to stderr. The fixed fixture emitted four progress lines in quiet mode.\nExample: Enable with a named output to examine the resulting short stderr log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          },
          "taffish:nativeDefault": {
            "doc": "The native verbosity level follows the number of --verbose or -v occurrences, starting at zero."
          }
        },
        {
          "id": "debug",
          "label": "Hidden parser debug level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--debug"
          },
          "doc": "Purpose: Set the integer accepted by the release's hidden debug option.\nValue: Supply an integer with --debug or -d. The option is declared in this version's CLI source and omitted from its normal help.\nIf omitted: The parser receives no debug level.\nConditions: The mkdssp implementation does not consult this value after parsing. Both spellings at level 2 produced the baseline annotation on 1CBS. Use verbose for diagnostics with a demonstrated effect.\nExample: 2 checks the accepted hidden flag against the unmodified 1CBS output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The parser receives no debug level."
          }
        },
        {
          "id": "coordinates",
          "label": "Protein coordinate file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read experimentally determined or modeled atomic coordinates for secondary-structure assignment.\nValue: Supply one mmCIF or PDB coordinate file, optionally gzip compressed. A sequence-only file does not provide atom positions.\nIf omitted: mkdssp prints usage on stderr and exits 1 without an input operand.\nConditions: Use a readable named file. For a source basename containing spaces, the reference cwltool runner needs --relax-path-checks when staging input. A dash with piped data did not supply coordinates. This program uses the first data block and model number 1. It can print a warning while trying mmCIF before successfully reading PDB.\nExample: 1cbs.cif.gz is the released human cellular retinoic acid binding protein fixture."
        },
        {
          "id": "output_file",
          "label": "Named result file",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected report to a path in the working directory.\nValue: Supply a writable output filename. Use a relative filename within the CWL job and choose an existing parent directory. The program overwrites an existing file.\nIf omitted: The native program writes to standard output. Select the standard-output form for that usage.\nConditions: A final .gz compresses either report. A bare dash routes the output to stdout. In this release .dssp.xz produces plain classic text, and .dssp.bz2 produces plain mmCIF when no format is given. An explicit format and compression are independent choices.\nExample: assigned.dssp.gz creates a gzip-compressed classic DSSP report when no format option is set."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report",
          "type": "File",
          "label": "DSSP structure report",
          "doc": "The named output contains the requested coordinate annotation or classic fixed-column report.",
          "outputBinding": {
            "glob": "$(inputs.output_file)"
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
          "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Inspected coordinate data, residue assignments, output bytes and diagnostics using the fixed ARM64 executable and upstream 1CBS fixture."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
          "date": "2026-12-02"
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
            "key": "coordinates",
            "label": "Input and result",
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_file"
              },
              {
                "input": "output_format"
              }
            ]
          },
          {
            "key": "assignment",
            "label": "Assignment and annotation",
            "inputs": [
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              }
            ]
          },
          {
            "key": "messages",
            "label": "Diagnostic output",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "supported-stretch",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "This implementation supports stretch lengths 2 and 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_pp_stretch"
              }
            }
          },
          {
            "key": "named-destination",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "output_file"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "-"
                  }
                }
              ]
            },
            "doc": "A named-file job requires a filename that receives the report. Use the stdout form to omit the output operand or use its dash spelling.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "by-name",
            "label": "Choose format from the result filename",
            "doc": "Give an input file and a writable output filename. The default for assigned.cif is annotated mmCIF. The .dssp suffix selects the classic report.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_file"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give an input file and a writable output filename. The default for assigned.cif is annotated mmCIF. The .dssp suffix selects the classic report.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.cif"
                  }
                ]
              },
              {
                "key": "legacy-gzip",
                "doc": "Generate a gzip-compressed classic report from PDB coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "pdb1cbs.ent.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.dssp.gz"
                  }
                ]
              },
              {
                "key": "mmcif-gzip",
                "doc": "Generate compressed annotated coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.cif.gz"
                  }
                ]
              },
              {
                "key": "spaces",
                "doc": "Preserve spaces in the input and output filenames. With cwltool, enable --relax-path-checks to stage this input basename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "space name.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned result.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-by-name",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "output_format"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "annotate",
            "label": "Save annotated mmCIF",
            "doc": "Force mmCIF output and read the standard segment and extended residue categories in the named coordinate document.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "output_file"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Force mmCIF output and read the standard segment and extended residue categories in the named coordinate document.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.cif"
                  }
                ]
              },
              {
                "key": "override",
                "doc": "Force mmCIF even when the output suffix would normally select classic DSSP.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.dssp"
                  }
                ]
              },
              {
                "key": "loops",
                "doc": "Include loop ranges in the standard segment table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "write_other"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "loops.cif"
                  }
                ]
              },
              {
                "key": "short-pp",
                "doc": "Use the minimum stretch of two to report additional PPII assignments on this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "min_pp_stretch"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "stretch.cif"
                  }
                ]
              },
              {
                "key": "dictionary",
                "doc": "Load the packaged mmCIF dictionary from an explicitly staged File.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "mmcif_dictionary"
                    },
                    "value": {
                      "class": "File",
                      "location": "dict.dic"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "dictionary.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "output_format"
                      },
                      "value": "mmcif"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "standard-only",
            "label": "Save only the standard annotation",
            "doc": "Write the populated _struct_conf table while suppressing DSSP-specific categories. Residue-level DSSP accessibility is unavailable in this output.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "output_file"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the populated _struct_conf table while suppressing DSSP-specific categories. Residue-level DSSP accessibility is unavailable in this output.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "no_dssp_categories"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "standard.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-standard-only",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "output_format"
                          },
                          "value": "mmcif"
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "no_dssp_categories"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "progress",
            "label": "Log the assignment stages",
            "doc": "Request one verbosity increment alongside a named report, then examine stderr for the coordinate and assignment stages.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output_file"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request one verbosity increment alongside a named report, then examine stderr for the coordinate and assignment stages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "progress.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-progress",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "verbose"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "classic",
            "label": "Save a classic DSSP report",
            "doc": "Force dssp format. Read fixed-column assignments, per-residue ACC and the protein surface total. The format has limits on chain names and residue numbers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "output_file"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Force dssp format. Read fixed-column assignments, per-residue ACC and the protein surface total. The format has limits on chain names and residue numbers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.pdb"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "assigned.txt"
                  }
                ]
              },
              {
                "key": "mmcif-input",
                "doc": "Read compressed mmCIF and emit the legacy residue table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "legacy.dssp"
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
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "output_format"
                      },
                      "value": "dssp"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "surface",
            "label": "Calculate and report mmCIF accessibility",
            "doc": "Choose full mmCIF and request solvent-accessible surface. Read the per-residue numeric values and the protein total. Classic output has accessibility by default.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "output_file"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose full mmCIF and request solvent-accessible surface. Read the per-residue numeric values and the protein total. Classic output has accessibility by default.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "pdb1cbs.ent.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "calculate_accessibility"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "surface.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-surface",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "output_format"
                          },
                          "value": "mmcif"
                        },
                        {
                          "op": "emitted",
                          "ref": {
                            "input": "calculate_accessibility"
                          }
                        },
                        {
                          "op": "not",
                          "arg": {
                            "op": "emitted",
                            "ref": {
                              "input": "no_dssp_categories"
                            }
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "structure",
            "label": "Named structure report",
            "doc": "In mmCIF, _struct_conf lists assignment segments with start and end identifiers. _dssp_struct_summary contains one row per residue when DSSP categories are enabled. Full mmCIF with accessibility requested records square angstroms per residue in _dssp_struct_summary.accessibility and the total in _dssp_statistics.accessible_surface_of_protein. Classic DSSP gives individual residues below the RESIDUE AA STRUCTURE header, a blank structure code for a loop, the per-residue ACC column and a protein surface total.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The rules cover the two stretch lengths and the requested destination. Filesystem permissions, coordinates and the classic report's identifier limits are checked by the native program."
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
      "id": "#trace-stdout",
      "class": "CommandLineTool",
      "label": "Inspect traced standard output",
      "doc": "Label an atomic coordinate file and write its report to the standard output stream. Use the explicit mkdssp command for file-first invocations. The 1CBS examples are the upstream program's packaged human structure fixture. A run can print a PDB parser warning and still write valid assignments. Repeated verbosity is exposed here as one flag per record. Each record adds one native switch.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp"
      ],
      "inputs": [
        {
          "id": "output_format",
          "label": "Report format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mmcif",
                "dssp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-format"
          },
          "doc": "Purpose: Select the annotated mmCIF document or the classic fixed-column DSSP report.\nValue: mmcif annotates the coordinate data with structured categories. dssp writes a residue table and summary in legacy fixed columns.\nIf omitted: For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF.\nConditions: An explicit format overrides the output suffix. Classic output rejects a pdb_strand_id longer than one character or a pdb_seq_num above 99999 with exit 2. Choose mmcif to retain larger identifiers.\nExample: dssp writes a classic report to stdout when the output operand is omitted.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format"
          },
          "taffish:nativeDefault": {
            "doc": "For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF."
          }
        },
        {
          "id": "min_pp_stretch",
          "label": "Minimum polyproline-II stretch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--min-pp-stretch"
          },
          "doc": "Purpose: Set the consecutive-residue criterion used to assign left-handed polyproline-II helices.\nValue: Use the integer 2 or 3. These are the two cases implemented by this release.\nIf omitted: The native default is 3.\nConditions: The option applies to either report format. On the released 1CBS fixture, 1 and 4 stopped with Unsupported stretch length.\nExample: 2 yielded six P assignments in the 1CBS residue table, in four HELX_LH_PP_P segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-pp-stretch"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is 3."
          }
        },
        {
          "id": "write_other",
          "label": "Include loop segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--write-other"
          },
          "doc": "Purpose: Include stretches classified as loop in mmCIF's standard secondary-structure ranges.\nValue: Enable the switch to add ranges with conf_type_id OTHER in _struct_conf.\nIf omitted: Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary.\nConditions: This flag affects mmCIF segment annotation. It made no change to the classic residue table.\nExample: Enable to include the twelve OTHER ranges found with the default stretch criterion on 1CBS.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write-other"
          },
          "taffish:nativeDefault": {
            "doc": "Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary."
          }
        },
        {
          "id": "no_dssp_categories",
          "label": "Omit DSSP-specific mmCIF categories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-dssp-categories"
          },
          "doc": "Purpose: Write the standard mmCIF secondary-structure annotation without the additional DSSP tables.\nValue: Enable to suppress categories such as _dssp_struct_summary and _dssp_statistics.\nIf omitted: The annotated mmCIF includes DSSP-specific categories alongside the standard annotation.\nConditions: The standard _struct_conf remains. An accessibility calculation combined with this switch has no per-residue DSSP accessibility column in the result. Classic output uses its own fixed columns.\nExample: Enable for a standards-only mmCIF that still lists the 1CBS secondary-structure segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-dssp-categories"
          },
          "taffish:nativeDefault": {
            "doc": "The annotated mmCIF includes DSSP-specific categories alongside the standard annotation."
          }
        },
        {
          "id": "calculate_accessibility",
          "label": "Calculate solvent-accessible surface",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--calculate-accessibility"
          },
          "doc": "Purpose: Calculate solvent-accessible surface area when producing annotated mmCIF.\nValue: Enable the switch to request the surface calculation. Read the per-residue area and the protein total in square angstroms.\nIf omitted: mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically.\nConditions: In full mmCIF read _dssp_struct_summary.accessibility and _dssp_statistics.accessible_surface_of_protein. A missing value is distinct from zero. Suppressing the DSSP categories removes these fields from the output.\nExample: The released 1CBS fixture yielded 137 numeric residue values and a total of 7905.01 square angstroms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--calculate-accessibility"
          },
          "taffish:nativeDefault": {
            "doc": "mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically."
          }
        },
        {
          "id": "mmcif_dictionary",
          "label": "mmCIF validation dictionary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--mmcif-dictionary",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Override the mmcif_pdbx.dic dictionary used to interpret coordinate records.\nValue: Supply a readable mmCIF dictionary File. The native CLI needs a directory component in the path, such as ./reference/dict.dic or an absolute path.\nIf omitted: The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary.\nConditions: This is the base mmCIF dictionary. A bare dictionary filename failed during parent-directory resolution. The separate --components and --extra-compounds switches mentioned in the upstream manual were rejected by this executable.\nExample: dict.dic in the dictionary example is a copy of the fixed image's mmcif_pdbx.dic, staged with an absolute file path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmcif-dictionary"
          },
          "taffish:nativeDefault": {
            "doc": "The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary."
          }
        },
        {
          "id": "verbose",
          "label": "Verbose messages",
          "type": {
            "type": "array",
            "items": {
              "type": "record",
              "name": "VerbosityFlagStdout",
              "fields": [
                {
                  "name": "flag",
                  "type": {
                    "type": "enum",
                    "symbols": [
                      "verbose"
                    ]
                  },
                  "label": "Add one verbose switch",
                  "doc": "Purpose: Add one --verbose occurrence.\nValue: Choose verbose.\nIf omitted: Each supplied record requires this member.\nConditions: Repeat records to increase the detail level.\nExample: Two records each containing flag=verbose emit --verbose twice.",
                  "inputBinding": {
                    "position": -10,
                    "prefix": "--",
                    "separate": false
                  }
                }
              ]
            }
          },
          "taffish:inputRole": "value",
          "doc": "Purpose: Raise the amount of diagnostic output. Repeating the option raises the verbosity again.\nValue: Each entry has one flag field with the value verbose and emits one --verbose switch. The native spelling -v is equivalent. Use two or more entries in the trace form.\nIf omitted: Native omission adds no verbosity. This trace form requires at least two entries. To request ordinary output choose the regular file or stdout form.\nConditions: At level two, component-loading messages preceded both mmCIF and classic data on stdout. Use a named data file for tracing. --quiet takes precedence even when verbose switches are present.\nExample: Supply two records, each with flag set to verbose, to emit --verbose twice. Use a named data file when tracing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          },
          "taffish:nativeDefault": {
            "doc": "Native omission adds no verbosity. This trace form requires at least two entries. To request ordinary output choose the regular file or stdout form."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce diagnostic detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Ask the native program to reduce its diagnostic verbosity during analysis.\nValue: Enable this switch without an argument.\nIf omitted: The native verbosity level follows the number of --verbose or -v occurrences, starting at zero.\nConditions: Quiet overrides verbose, but some library paths still print progress to stderr. The fixed fixture emitted four progress lines in quiet mode.\nExample: Enable with a named output to examine the resulting short stderr log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          },
          "taffish:nativeDefault": {
            "doc": "The native verbosity level follows the number of --verbose or -v occurrences, starting at zero."
          }
        },
        {
          "id": "debug",
          "label": "Hidden parser debug level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--debug"
          },
          "doc": "Purpose: Set the integer accepted by the release's hidden debug option.\nValue: Supply an integer with --debug or -d. The option is declared in this version's CLI source and omitted from its normal help.\nIf omitted: The parser receives no debug level.\nConditions: The mkdssp implementation does not consult this value after parsing. Both spellings at level 2 produced the baseline annotation on 1CBS. Use verbose for diagnostics with a demonstrated effect.\nExample: 2 checks the accepted hidden flag against the unmodified 1CBS output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The parser receives no debug level."
          }
        },
        {
          "id": "coordinates",
          "label": "Protein coordinate file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read experimentally determined or modeled atomic coordinates for secondary-structure assignment.\nValue: Supply one mmCIF or PDB coordinate file, optionally gzip compressed. A sequence-only file does not provide atom positions.\nIf omitted: mkdssp prints usage on stderr and exits 1 without an input operand.\nConditions: Use a readable named file. For a source basename containing spaces, the reference cwltool runner needs --relax-path-checks when staging input. A dash with piped data did not supply coordinates. This program uses the first data block and model number 1. It can print a warning while trying mmCIF before successfully reading PDB.\nExample: 1cbs.cif.gz is the released human cellular retinoic acid binding protein fixture."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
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
          "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Compared repeated flags, both data destinations and quiet precedence in the fixed release."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
          "date": "2026-12-02"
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
            "key": "coordinates",
            "label": "Input and result",
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_format"
              }
            ]
          },
          {
            "key": "assignment",
            "label": "Assignment and annotation",
            "inputs": [
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              }
            ]
          },
          {
            "key": "messages",
            "label": "Diagnostic output",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "supported-stretch",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "This implementation supports stretch lengths 2 and 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_pp_stretch"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "trace",
            "label": "Inspect diagnostics mixed with a streamed report",
            "doc": "Read the captured raw stdout with two or more verbose switches. Component-loading messages can precede the data block or classic report. Use a named file when feeding a downstream structure parser.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the captured raw stdout with two or more verbose switches. Component-loading messages can precede the data block or classic report. Use a named file when feeding a downstream structure parser.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "quiet-precedence",
                "doc": "Quiet takes precedence over the repeated switches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "triple",
                "doc": "Request three independent verbosity increments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "classic",
                "doc": "Select classic data under repeated tracing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trace",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "verbose"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The coordinate report is captured in capture.stdout. Repeated verbosity can insert diagnostic text before the report. In mmCIF, _struct_conf lists assignment segments with start and end identifiers. _dssp_struct_summary contains one row per residue when DSSP categories are enabled. Full mmCIF with accessibility requested records square angstroms per residue in _dssp_struct_summary.accessibility and the total in _dssp_statistics.accessible_surface_of_protein. Classic DSSP gives individual residues below the RESIDUE AA STRUCTURE header, a blank structure code for a loop, the per-residue ACC column and a protein surface total.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "The required group has no whole-array binding. Each flag leaf emits one --verbose switch. The tested CWL forms preserve two and three occurrences. Coordinate validity and identifier limits are native runtime conditions."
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
      "id": "#trace-file",
      "class": "CommandLineTool",
      "label": "Trace an assignment to a named file",
      "doc": "Label an atomic coordinate file and save the result in a named file. Use the explicit mkdssp command for file-first invocations. The 1CBS examples are the upstream program's packaged human structure fixture. A run can print a PDB parser warning and still write valid assignments. Repeated verbosity is exposed here as one flag per record. Each record adds one native switch.",
      "baseCommand": [
        "taf-dssp",
        "mkdssp"
      ],
      "inputs": [
        {
          "id": "output_format",
          "label": "Report format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mmcif",
                "dssp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--output-format"
          },
          "doc": "Purpose: Select the annotated mmCIF document or the classic fixed-column DSSP report.\nValue: mmcif annotates the coordinate data with structured categories. dssp writes a residue table and summary in legacy fixed columns.\nIf omitted: For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF.\nConditions: An explicit format overrides the output suffix. Classic output rejects a pdb_strand_id longer than one character or a pdb_seq_num above 99999 with exit 2. Choose mmcif to retain larger identifiers.\nExample: dssp writes a classic report to stdout when the output operand is omitted.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output-format"
          },
          "taffish:nativeDefault": {
            "doc": "For standard output the default is mmCIF. For a named output, a case-sensitive .dssp selects classic DSSP, including .dssp.gz and .dssp.xz. Other tested names select mmCIF."
          }
        },
        {
          "id": "min_pp_stretch",
          "label": "Minimum polyproline-II stretch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--min-pp-stretch"
          },
          "doc": "Purpose: Set the consecutive-residue criterion used to assign left-handed polyproline-II helices.\nValue: Use the integer 2 or 3. These are the two cases implemented by this release.\nIf omitted: The native default is 3.\nConditions: The option applies to either report format. On the released 1CBS fixture, 1 and 4 stopped with Unsupported stretch length.\nExample: 2 yielded six P assignments in the 1CBS residue table, in four HELX_LH_PP_P segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-pp-stretch"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is 3."
          }
        },
        {
          "id": "write_other",
          "label": "Include loop segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--write-other"
          },
          "doc": "Purpose: Include stretches classified as loop in mmCIF's standard secondary-structure ranges.\nValue: Enable the switch to add ranges with conf_type_id OTHER in _struct_conf.\nIf omitted: Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary.\nConditions: This flag affects mmCIF segment annotation. It made no change to the classic residue table.\nExample: Enable to include the twelve OTHER ranges found with the default stretch criterion on 1CBS.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write-other"
          },
          "taffish:nativeDefault": {
            "doc": "Loop stretches are omitted from that range table. Per-residue entries can still exist in the DSSP summary."
          }
        },
        {
          "id": "no_dssp_categories",
          "label": "Omit DSSP-specific mmCIF categories",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--no-dssp-categories"
          },
          "doc": "Purpose: Write the standard mmCIF secondary-structure annotation without the additional DSSP tables.\nValue: Enable to suppress categories such as _dssp_struct_summary and _dssp_statistics.\nIf omitted: The annotated mmCIF includes DSSP-specific categories alongside the standard annotation.\nConditions: The standard _struct_conf remains. An accessibility calculation combined with this switch has no per-residue DSSP accessibility column in the result. Classic output uses its own fixed columns.\nExample: Enable for a standards-only mmCIF that still lists the 1CBS secondary-structure segments.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-dssp-categories"
          },
          "taffish:nativeDefault": {
            "doc": "The annotated mmCIF includes DSSP-specific categories alongside the standard annotation."
          }
        },
        {
          "id": "calculate_accessibility",
          "label": "Calculate solvent-accessible surface",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--calculate-accessibility"
          },
          "doc": "Purpose: Calculate solvent-accessible surface area when producing annotated mmCIF.\nValue: Enable the switch to request the surface calculation. Read the per-residue area and the protein total in square angstroms.\nIf omitted: mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically.\nConditions: In full mmCIF read _dssp_struct_summary.accessibility and _dssp_statistics.accessible_surface_of_protein. A missing value is distinct from zero. Suppressing the DSSP categories removes these fields from the output.\nExample: The released 1CBS fixture yielded 137 numeric residue values and a total of 7905.01 square angstroms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--calculate-accessibility"
          },
          "taffish:nativeDefault": {
            "doc": "mmCIF leaves accessibility unmeasured by default. Classic DSSP calculates it automatically."
          }
        },
        {
          "id": "mmcif_dictionary",
          "label": "mmCIF validation dictionary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--mmcif-dictionary",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Override the mmcif_pdbx.dic dictionary used to interpret coordinate records.\nValue: Supply a readable mmCIF dictionary File. The native CLI needs a directory component in the path, such as ./reference/dict.dic or an absolute path.\nIf omitted: The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary.\nConditions: This is the base mmCIF dictionary. A bare dictionary filename failed during parent-directory resolution. The separate --components and --extra-compounds switches mentioned in the upstream manual were rejected by this executable.\nExample: dict.dic in the dictionary example is a copy of the fixed image's mmcif_pdbx.dic, staged with an absolute file path.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mmcif-dictionary"
          },
          "taffish:nativeDefault": {
            "doc": "The fixed image uses its installed mmcif_pdbx.dic, DSSP extension dictionary and chemical component dictionary."
          }
        },
        {
          "id": "verbose",
          "label": "Verbose messages",
          "type": {
            "type": "array",
            "items": {
              "type": "record",
              "name": "VerbosityFlagFile",
              "fields": [
                {
                  "name": "flag",
                  "type": {
                    "type": "enum",
                    "symbols": [
                      "verbose"
                    ]
                  },
                  "label": "Add one verbose switch",
                  "doc": "Purpose: Add one --verbose occurrence.\nValue: Choose verbose.\nIf omitted: Each supplied record requires this member.\nConditions: Repeat records to increase the detail level.\nExample: Two records each containing flag=verbose emit --verbose twice.",
                  "inputBinding": {
                    "position": -10,
                    "prefix": "--",
                    "separate": false
                  }
                }
              ]
            }
          },
          "taffish:inputRole": "value",
          "doc": "Purpose: Raise the amount of diagnostic output. Repeating the option raises the verbosity again.\nValue: Each entry has one flag field with the value verbose and emits one --verbose switch. The native spelling -v is equivalent. Use two or more entries in the trace form.\nIf omitted: Native omission adds no verbosity. This trace form requires at least two entries. To request ordinary output choose the regular file or stdout form.\nConditions: At level two, component-loading messages preceded both mmCIF and classic data on stdout. Use a named data file for tracing. --quiet takes precedence even when verbose switches are present.\nExample: Supply two records, each with flag set to verbose, to emit --verbose twice. Use a named data file when tracing.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          },
          "taffish:nativeDefault": {
            "doc": "Native omission adds no verbosity. This trace form requires at least two entries. To request ordinary output choose the regular file or stdout form."
          }
        },
        {
          "id": "quiet",
          "label": "Reduce diagnostic detail",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--quiet"
          },
          "doc": "Purpose: Ask the native program to reduce its diagnostic verbosity during analysis.\nValue: Enable this switch without an argument.\nIf omitted: The native verbosity level follows the number of --verbose or -v occurrences, starting at zero.\nConditions: Quiet overrides verbose, but some library paths still print progress to stderr. The fixed fixture emitted four progress lines in quiet mode.\nExample: Enable with a named output to examine the resulting short stderr log.",
          "taffish:cli": {
            "origin": "local",
            "long": "--quiet"
          },
          "taffish:nativeDefault": {
            "doc": "The native verbosity level follows the number of --verbose or -v occurrences, starting at zero."
          }
        },
        {
          "id": "debug",
          "label": "Hidden parser debug level",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--debug"
          },
          "doc": "Purpose: Set the integer accepted by the release's hidden debug option.\nValue: Supply an integer with --debug or -d. The option is declared in this version's CLI source and omitted from its normal help.\nIf omitted: The parser receives no debug level.\nConditions: The mkdssp implementation does not consult this value after parsing. Both spellings at level 2 produced the baseline annotation on 1CBS. Use verbose for diagnostics with a demonstrated effect.\nExample: 2 checks the accepted hidden flag against the unmodified 1CBS output.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The parser receives no debug level."
          }
        },
        {
          "id": "coordinates",
          "label": "Protein coordinate file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read experimentally determined or modeled atomic coordinates for secondary-structure assignment.\nValue: Supply one mmCIF or PDB coordinate file, optionally gzip compressed. A sequence-only file does not provide atom positions.\nIf omitted: mkdssp prints usage on stderr and exits 1 without an input operand.\nConditions: Use a readable named file. For a source basename containing spaces, the reference cwltool runner needs --relax-path-checks when staging input. A dash with piped data did not supply coordinates. This program uses the first data block and model number 1. It can print a warning while trying mmCIF before successfully reading PDB.\nExample: 1cbs.cif.gz is the released human cellular retinoic acid binding protein fixture."
        },
        {
          "id": "output_file",
          "label": "Named result file",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected report to a path in the working directory.\nValue: Supply a writable output filename. Use a relative filename within the CWL job and choose an existing parent directory. The program overwrites an existing file.\nIf omitted: The native program writes to standard output. Select the standard-output form for that usage.\nConditions: A final .gz compresses either report. A bare dash routes the output to stdout. In this release .dssp.xz produces plain classic text, and .dssp.bz2 produces plain mmCIF when no format is given. An explicit format and compression are independent choices.\nExample: assigned.dssp.gz creates a gzip-compressed classic DSSP report when no format option is set."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report",
          "type": "File",
          "label": "DSSP structure report",
          "doc": "The named output contains the requested coordinate annotation or classic fixed-column report.",
          "outputBinding": {
            "glob": "$(inputs.output_file)"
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
          "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Compared repeated flags, both data destinations and quiet precedence in the fixed release."
          ],
          "evidence": "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
          "date": "2026-12-02"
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
            "key": "coordinates",
            "label": "Input and result",
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "output_file"
              },
              {
                "input": "output_format"
              }
            ]
          },
          {
            "key": "assignment",
            "label": "Assignment and annotation",
            "inputs": [
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              }
            ]
          },
          {
            "key": "messages",
            "label": "Diagnostic output",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "supported-stretch",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 2
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "min_pp_stretch"
                  },
                  "value": 3
                }
              ]
            },
            "doc": "This implementation supports stretch lengths 2 and 3.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_pp_stretch"
              }
            }
          },
          {
            "key": "named-destination",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "output_file"
                    },
                    "value": ""
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "eq",
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "-"
                  }
                }
              ]
            },
            "doc": "A named-file job requires a filename that receives the report. Use the stdout form to omit the output operand or use its dash spelling.",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "trace",
            "label": "Trace an assignment into a named report",
            "doc": "Two or more native verbose switches enable component detail. Read the unmodified annotation from the named data file and diagnostics from the streams.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output_file"
              },
              {
                "input": "output_format"
              },
              {
                "input": "min_pp_stretch"
              },
              {
                "input": "write_other"
              },
              {
                "input": "no_dssp_categories"
              },
              {
                "input": "calculate_accessibility"
              },
              {
                "input": "mmcif_dictionary"
              },
              {
                "input": "quiet"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "coordinates"
              },
              {
                "input": "verbose"
              },
              {
                "input": "output_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Two or more native verbose switches enable component detail. Read the unmodified annotation from the named data file and diagnostics from the streams.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "trace.cif"
                  }
                ]
              },
              {
                "key": "quiet-precedence",
                "doc": "Quiet takes precedence over the repeated switches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "quiet.cif"
                  }
                ]
              },
              {
                "key": "triple",
                "doc": "Request three independent verbosity increments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "structure.cif"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "triple.cif"
                  }
                ]
              },
              {
                "key": "classic",
                "doc": "Select classic data under repeated tracing.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": {
                      "class": "File",
                      "location": "1cbs.cif.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output_format"
                    },
                    "value": "dssp"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": [
                      {
                        "flag": "verbose"
                      },
                      {
                        "flag": "verbose"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output_file"
                    },
                    "value": "trace.dssp"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-trace",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "coordinates"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "verbose"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
                  "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "structure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Detailed tracing can print component-loading messages to stdout. Read the named file for structure data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Progress and parser diagnostics. PDB input can produce an initial mmCIF parsing warning before a successful fallback.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "structure",
            "label": "Named structure report",
            "doc": "In mmCIF, _struct_conf lists assignment segments with start and end identifiers. _dssp_struct_summary contains one row per residue when DSSP categories are enabled. Full mmCIF with accessibility requested records square angstroms per residue in _dssp_struct_summary.accessibility and the total in _dssp_statistics.accessible_surface_of_protein. Classic DSSP gives individual residues below the RESIDUE AA STRUCTURE header, a blank structure code for a loop, the per-residue ACC column and a protein surface total.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/src/mkdssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/runtime-01/files/help.stderr",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp-io.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/libdssp/src/dssp.cpp",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/upstream/doc/mkdssp.md",
              "../../../../../../logs/bio/tools/dssp/4.6.1-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "The required group has no whole-array binding. Each flag leaf emits one --verbose switch. The tested CWL forms preserve two and three occurrences. Coordinate validity and identifier limits are native runtime conditions."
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
