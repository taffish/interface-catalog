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
  "taffish:entryBasis": "Filtlong v0.3.1 supplies one native program, filtlong. All native flags are accounted for by the filter forms and fixed query entries. Release and compile queries belong to the TAFFISH launcher. The two filter forms invoke the same owned executable.",
  "taffish:app": {
    "repository": "https://github.com/taffish/filtlong",
    "name": "filtlong",
    "version": "0.3.1-r1",
    "command": "taf-filtlong"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Filtlong task",
      "doc": "Open the package guide with --help or -h. Choose the filtering form for numerical values or the literal-value form for units and exact decimals. Native help, upstream version and package version have separate entries. The short-read-only command printed in this release guide also needs a threshold or manipulation.",
      "baseCommand": [
        "taf-filtlong",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The packaged usage guide is printed to stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "If the guide cannot be opened the wrapper reports the problem here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "The packaged usage guide is printed to stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "If the guide cannot be opened the wrapper reports the problem here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#release",
            "#preview",
            "#native-help",
            "#native-version",
            "#filter",
            "#filter-tokens"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a Filtlong task",
            "doc": "Open the package guide with --help or -h. Choose the filtering form for numerical values or the literal-value form for units and exact decimals. Native help, upstream version and package version have separate entries. The short-read-only command printed in this release guide also needs a threshold or manipulation.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the package guide with --help or -h. Choose the filtering form for numerical values or the literal-value form for units and exact decimals. Native help, upstream version and package version have separate entries. The short-read-only command printed in this release guide also needs a threshold or manipulation.",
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
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The packaged usage guide is printed to stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "If the guide cannot be opened the wrapper reports the problem here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The fixed query has no data inputs or optional operands. Both result streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH release",
      "doc": "Run the host-side --version query or its -v alias to obtain the full packaging version and canonical repository. No input files are needed.",
      "baseCommand": [
        "taf-filtlong",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The report includes package filtlong and version 0.3.1-r1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The host query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "The report includes package filtlong and version 0.3.1-r1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The host query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Identify the TAFFISH release",
            "doc": "Run the host-side --version query or its -v alias to obtain the full packaging version and canonical repository. No input files are needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the host-side --version query or its -v alias to obtain the full packaging version and canonical repository. No input files are needed.",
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
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The report includes package filtlong and version 0.3.1-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "The host query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The fixed query has no data inputs or optional operands. Both result streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the wrapper command",
      "doc": "Print the selected backend command for the default invocation without running Filtlong. To preview a filter manually, append filtlong --min_length 32 reads.fq after --compile.",
      "baseCommand": [
        "taf-filtlong",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the compiled shell command, including the image and executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "An unavailable forced backend can report its error here.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the compiled shell command, including the image and executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unavailable forced backend can report its error here."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Preview the wrapper command",
            "doc": "Print the selected backend command for the default invocation without running Filtlong. To preview a filter manually, append filtlong --min_length 32 reads.fq after --compile.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the selected backend command for the default invocation without running Filtlong. To preview a filter manually, append filtlong --min_length 32 reads.fq after --compile.",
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
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the compiled shell command, including the image and executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "An unavailable forced backend can report its error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/wrapper/docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The fixed query has no data inputs or optional operands. Both result streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native option list",
      "doc": "Run filtlong --help or filtlong -h. A bare taf-filtlong also reaches the native menu. No data files are needed.",
      "baseCommand": [
        "taf-filtlong",
        "filtlong",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native usage query leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The v0.3.1 option list and positional input appear on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "diagnostic",
          "doc": "The native usage query leaves stdout empty."
        },
        "stderr": {
          "role": "data",
          "doc": "The v0.3.1 option list and positional input appear on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Read the native option list",
            "doc": "Run filtlong --help or filtlong -h. A bare taf-filtlong also reaches the native menu. No data files are needed.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run filtlong --help or filtlong -h. A bare taf-filtlong also reaches the native menu. No data files are needed.",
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
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native usage query leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Native option menu",
            "doc": "The v0.3.1 option list and positional input appear on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The fixed query has no data inputs or optional operands. Both result streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Identify the upstream version",
      "doc": "Select the explicit filtlong program and its --version option. This reports its upstream build without reading data.",
      "baseCommand": [
        "taf-filtlong",
        "filtlong",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read Filtlong v0.3.1 on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "The native version query normally leaves stderr empty.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read Filtlong v0.3.1 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The native version query normally leaves stderr empty."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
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
            "key": "show",
            "label": "Identify the upstream version",
            "doc": "Select the explicit filtlong program and its --version option. This reports its upstream build without reading data.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the explicit filtlong program and its --version option. This reports its upstream build without reading data.",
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
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read Filtlong v0.3.1 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "The native version query normally leaves stderr empty.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/arm64/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The fixed query has no data inputs or optional operands. Both result streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#filter",
      "class": "CommandLineTool",
      "label": "Filter long reads with numerical thresholds",
      "doc": "Use whole bases and numerical percentages for length and quality filtering, base budgets or reference-guided trimming and splitting. Supply one named FASTQ or reference-supported FASTA file and at least one threshold or manipulation. Specify the native executable explicitly in the package invocation. Long options take a separate value token. Files must be readable twice. A hyphen is a literal filename. The input format and reference k-mer contents are checked at run time.",
      "baseCommand": [
        "taf-filtlong",
        "filtlong"
      ],
      "inputs": [
        {
          "id": "target_bases",
          "label": "Total bases to retain",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--target_bases"
          },
          "doc": "Purpose: Keep the highest-scoring whole reads or retained fragments until their cumulative length reaches the budget.\nValue: Positive number of bases. Enter whole bases here. Choose the literal-value form for decimal unit suffixes.\nIf omitted: No absolute output budget applies.\nConditions: The last selected record may take the total past this target. When a percentage is also supplied Filtlong uses the smaller target. The upstream parser converts through floating point before casting very large counts.\nExample: Pass --target_bases 34.",
          "taffish:cli": {
            "origin": "local",
            "long": "--target_bases",
            "short": "-t"
          }
        },
        {
          "id": "keep_percent",
          "label": "Percentage of original bases",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--keep_percent"
          },
          "doc": "Purpose: Calculate a base budget from the length of every original input record before hard filters or trimming.\nValue: Percentage strictly between 0 and 100. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: No percentage budget applies.\nConditions: The product is truncated to a whole base. A small positive percentage can give a zero-base target. Filtlong keeps whole surviving records.\nExample: Pass --keep_percent 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep_percent",
            "short": "-p"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_length"
          },
          "doc": "Purpose: Discard records shorter than this many bases, including fragments formed by trimming or splitting.\nValue: A positive base count within the signed 32-bit range. Enter whole bases here. Choose the literal-value form for decimal unit suffixes.\nIf omitted: No lower length cutoff applies.\nConditions: Equality passes. If the minimum exceeds the maximum, the run can return an empty stream.\nExample: Pass --min_length 24.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length",
            "short": "-l"
          }
        },
        {
          "id": "max_length",
          "label": "Maximum retained length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_length"
          },
          "doc": "Purpose: Discard records longer than this many bases.\nValue: A positive base count within the signed 32-bit range. Enter whole bases here. Choose the literal-value form for decimal unit suffixes.\nIf omitted: No upper length cutoff applies.\nConditions: Equality passes. A maximum length and a total base budget measure different quantities.\nExample: Pass --max_length 24.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_length",
            "short": "-L"
          }
        },
        {
          "id": "min_mean_q",
          "label": "Minimum average base quality",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--min_mean_q"
          },
          "doc": "Purpose: Filter each read or fragment by the average of its unnormalized per-base qualities.\nValue: Positive percentage. The raw mean normally lies from 0 to 100. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: No mean-quality cutoff applies.\nConditions: Without a usable reference, FASTQ supplies Phred+33 probabilities. With a usable reference the score measures coverage by matching 16-mers. Values above 100 are accepted and can discard every read.\nExample: Pass --min_mean_q 80.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_mean_q",
            "short": "-q"
          }
        },
        {
          "id": "min_window_q",
          "label": "Minimum worst-window quality",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--min_window_q"
          },
          "doc": "Purpose: Reject a read if its least-supported sliding window falls below the threshold.\nValue: Positive percentage on the raw quality scale. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: No window-quality cutoff applies.\nConditions: Use window_size to set the window length. A read no longer than the window uses its whole-read mean. Equality passes.\nExample: Pass --min_window_q 90.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_window_q"
          }
        },
        {
          "id": "assembly",
          "label": "Reference assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect forward and reverse-complement 16-mers from a reference assembly for per-base scoring and read manipulation.\nValue: One readable reference FASTA file.\nIf omitted: Short-reference slots can still provide reference 16-mers. With no usable reference, FASTQ uses its qualities.\nConditions: FASTA long reads require a nonempty reference set. A short or incomplete reference can penalize uncovered sequence. Assembly and short-read references can be combined.\nExample: Pass --assembly ref.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly",
            "short": "-a"
          }
        },
        {
          "id": "short_1",
          "label": "First short-read reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--short_1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add short-read evidence to the reference k-mer set. This slot also accepts a single unpaired reference file.\nValue: One short-read FASTQ file, conventionally read 1 of a pair.\nIf omitted: The remaining reference slots and assembly are still available.\nConditions: The parser accepts either slot alone. Counts accumulate across supplied files. The release uses a Bloom filter and a threshold of four observations for short-read k-mers.\nExample: Pass --short_1 short4.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--short_1",
            "short": "-1"
          }
        },
        {
          "id": "short_2",
          "label": "Second short-read reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--short_2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add another source of short-read k-mers, or use this slot on its own.\nValue: One short-read FASTQ file, conventionally read 2 of a pair.\nIf omitted: Scoring can use an assembly or the first short-read file.\nConditions: Short files contribute to the same set. Pair identifiers are not joined. At least one filter or manipulation must accompany the references.\nExample: Pass --short_2 short-right.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--short_2",
            "short": "-2"
          }
        },
        {
          "id": "length_weight",
          "label": "Length contribution to ranking",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--length_weight"
          },
          "doc": "Purpose: Set the contribution of the length score to the weighted ranking.\nValue: Nonnegative relative weight. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: The native weight is 1.\nConditions: The length score reaches 50 at 5,000 bases. Hard length cutoffs still apply when this weight is zero.\nExample: Pass --length_weight 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "mean_q_weight",
          "label": "Mean-quality contribution to ranking",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--mean_q_weight"
          },
          "doc": "Purpose: Scale the influence of the normalized mean quality in the geometric mean used to rank reads.\nValue: Nonnegative relative weight. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: The native weight is 1.\nConditions: A weight is independent of the raw mean-quality cutoff. When input qualities have no variation the normalized score can display nan.\nExample: Pass --mean_q_weight 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mean_q_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "window_q_weight",
          "label": "Worst-window contribution to ranking",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--window_q_weight"
          },
          "doc": "Purpose: Adjust the penalty from window quality relative to mean quality when ranking retained reads.\nValue: Nonnegative relative weight. Enter a number in this form. Filtlong expects an ordinary decimal token on the command line.\nIf omitted: The native weight is 1.\nConditions: Zero suppresses this ranking penalty. Setting all weights to zero is accepted and can give undefined rankings.\nExample: Pass --window_q_weight 0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--window_q_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "window_size",
          "label": "Length of the quality window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--window_size"
          },
          "doc": "Purpose: Choose the number of consecutive bases used to compute each window mean.\nValue: Positive integer in bases.\nIf omitted: The native window length is 250 bases.\nConditions: The worst window contributes to the ranking and to min_window_q when that cutoff is set. Window size alone does not select a filter.\nExample: Pass --window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--window_size"
          },
          "taffish:nativeDefault": {
            "doc": "The native window length is 250 bases."
          }
        },
        {
          "id": "trim",
          "label": "Trim unsupported ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--trim"
          },
          "doc": "Purpose: Remove unsupported terminal bases around reference-supported sequence and evaluate the resulting fragment.\nValue: A switch with no value.\nIf omitted: The original ends stay in place unless a split also removes an end run.\nConditions: Supply an assembly or at least one short-read reference. A reference with no usable k-mers does not provide trim boundaries.\nExample: Enable --trim on a filtering job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim"
          }
        },
        {
          "id": "split",
          "label": "Split at unsupported runs",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--split"
          },
          "doc": "Purpose: Cut at consecutive bases outside matching reference 16-mers when the run reaches this length.\nValue: Positive number of consecutive bases within the signed 32-bit range. Enter whole bases here. Choose the literal-value form for decimal unit suffixes.\nIf omitted: No split-length operation is applied.\nConditions: Supply an assembly or short-read reference. Trimming may be combined with splitting. If cuts yield child records, their identifiers carry 1-based inclusive coordinates.\nExample: Pass --split 7.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split"
          }
        },
        {
          "id": "verbose",
          "label": "Report per-read scores",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Write raw per-read length, mean and worst-window quality, followed by a normalized ranking table, to stderr.\nValue: A switch with no value.\nIf omitted: Write ordinary progress messages without the per-read tables.\nConditions: Select a filter or manipulation as well. Inspect the raw values above the table to interpret min_mean_q and min_window_q.\nExample: Enable --verbose on a filtering job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "reads",
          "label": "Long reads to filter",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read this named input twice and emit surviving records in original order.\nValue: One plain or gzip-compressed file containing only FASTQ or only FASTA. Use unique read names before the first whitespace.\nIf omitted: Analysis requires a positional input file.\nConditions: Use a readable file that can be reopened. Plain '-' is treated as a filename. FASTA requires usable external reference 16-mers.\nExample: Select reads.fq as the final positional file."
        }
      ],
      "stdout": "retained.reads",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval.",
          "outputBinding": {
            "glob": "retained.reads"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads.",
          "outputBinding": {
            "glob": "filtlong.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Native filtering, manipulation, score output and rejection cases on the two pinned images with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json"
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
            "key": "reads",
            "label": "Long reads",
            "inputs": [
              {
                "input": "reads"
              }
            ]
          },
          {
            "key": "cutoffs",
            "label": "Filtering and base budgets",
            "inputs": [
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              }
            ]
          },
          {
            "key": "reference",
            "label": "Reference files",
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              }
            ]
          },
          {
            "key": "scores",
            "label": "Scoring and diagnostics",
            "inputs": [
              {
                "input": "window_size"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "verbose"
              }
            ]
          },
          {
            "key": "edits",
            "label": "Read manipulation",
            "inputs": [
              {
                "input": "trim"
              },
              {
                "input": "split"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "choose-action",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "target_bases"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_length"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_length"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "keep_percent"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_mean_q"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_window_q"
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
                        "input": "trim"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "trim"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select at least one length, quality or base-budget threshold, trimming or splitting. References, weights, the window length and verbose reporting alone cannot start a filtering job.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "trim-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "short_1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_2"
                  }
                }
              ]
            },
            "doc": "Supply at least one assembly or short-read reference for trim.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "trim"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "split-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "short_1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_2"
                  }
                }
              ]
            },
            "doc": "Supply at least one assembly or short-read reference for split.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "value-target-bases",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "target_bases"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "target_bases"
              }
            }
          },
          {
            "key": "value-min-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "min_length"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_length"
              }
            }
          },
          {
            "key": "value-max-length",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "max_length"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_length"
              }
            }
          },
          {
            "key": "value-split",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "split"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "value-keep-percent",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "keep_percent"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "keep_percent"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "The percentage must be strictly greater than zero and strictly less than 100.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "keep_percent"
              }
            }
          },
          {
            "key": "value-min-mean-q",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "min_mean_q"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_mean_q"
              }
            }
          },
          {
            "key": "value-min-window-q",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "min_window_q"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_window_q"
              }
            }
          },
          {
            "key": "value-length-weight",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "length_weight"
              },
              "value": 0
            },
            "doc": "This relative weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length_weight"
              }
            }
          },
          {
            "key": "value-mean-q-weight",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "mean_q_weight"
              },
              "value": 0
            },
            "doc": "This relative weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "mean_q_weight"
              }
            }
          },
          {
            "key": "value-window-q-weight",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "window_q_weight"
              },
              "value": 0
            },
            "doc": "This relative weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window_q_weight"
              }
            }
          },
          {
            "key": "value-window-size",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "window_size"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window_size"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "length",
            "label": "Keep reads in a length range",
            "doc": "Supply a named FASTQ and at least one length bound. A bound includes its endpoint. FASTA also works when a nonempty reference set is available.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "min_length"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "min_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a named FASTQ and at least one length bound. A bound includes its endpoint. FASTA also works when a nonempty reference set is available.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 32
                  }
                ]
              },
              {
                "key": "both-limits",
                "doc": "Keep both 24-base records in input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 24
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 24
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Filter a gzip input by length and raw mean quality. Stdout is plain FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 90
                  }
                ]
              },
              {
                "key": "empty-output",
                "doc": "These individually valid cutoffs have an empty intersection. Expect a successful empty data file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "min_length"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "max_length"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "fastq-quality",
            "label": "Filter FASTQ by its own qualities",
            "doc": "Choose this for a named FASTQ and a mean or worst-window cutoff without an external reference. A whole-read average may mask a poor four-base window.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose this for a named FASTQ and a mean or worst-window cutoff without an external reference. A whole-read average may mask a poor four-base window.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 80
                  }
                ]
              },
              {
                "key": "worst-window",
                "doc": "Require 90% in the worst four-base window. Inspect the raw and normalized tables on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_window_q"
                    },
                    "value": 90
                  },
                  {
                    "ref": {
                      "input": "window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "above-range",
                "doc": "A raw mean threshold above 100 is accepted. This input yields an empty FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 101
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastq-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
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
                                  "input": "short_1"
                                }
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "short_2"
                                }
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
                                "input": "min_mean_q"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "min_window_q"
                              }
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "budget",
            "label": "Keep the highest-ranked records within a base budget",
            "doc": "Choose an absolute base count or a percentage of all original bases. If both are supplied the smaller target governs. Selection keeps whole records, including the record that reaches the target, then prints them in input order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "target_bases"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an absolute base count or a percentage of all original bases. If both are supplied the smaller target governs. Selection keeps whole records, including the record that reaches the target, then prints them in input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": 34
                  }
                ]
              },
              {
                "key": "percent",
                "doc": "Combine a length cutoff with 40% of the 92 original bases. Stderr reports a target of 36 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 24
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": 40
                  }
                ]
              },
              {
                "key": "smaller-budget",
                "doc": "Set both budgets. The 32-base cap selects the single 32-base record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "weights",
                "doc": "Choose the relative influence of length, normalized mean and worst-window quality when ranking the four reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "length_weight"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "mean_q_weight"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "window_q_weight"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "small-percent",
                "doc": "A small positive fraction of this input rounds down to a zero-base budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": 0.1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-budget",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "target_bases"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "keep_percent"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "assembly-reference",
            "label": "Score reads against an assembly",
            "doc": "Choose this for a named reference assembly and at least one filtering or manipulation operation. Coverage by the reference's 16-mers supplies per-base qualities. FASTA long reads require a nonempty reference set.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose this for a named reference assembly and at least one filtering or manipulation operation. Coverage by the reference's 16-mers supplies per-base qualities. FASTA long reads require a nonempty reference set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "gzip-fasta",
                "doc": "Read gzipped FASTA and return uncompressed FASTA with the retained identifier and comment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "combined-references",
                "doc": "Combine assembly and short-read evidence for the same input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short3.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "short-reference",
            "label": "Score reads with one or two short-read files",
            "doc": "Supply either short-reference slot or both and select a cutoff or manipulation. The two files add observations to one k-mer set. Filtlong does not need matching pair names. For FASTA, the set must contain usable 16-mers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "short_1"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "short_1"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply either short-reference slot or both and select a cutoff or manipulation. The two files add observations to one k-mer set. Filtlong does not need matching pair names. For FASTA, the set must contain usable 16-mers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short4.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "second-only",
                "doc": "Supply only the second slot with four observations of the artificial reference k-mer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_2"
                    },
                    "value": {
                      "class": "File",
                      "location": "short4.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Use two distinct artificial short-read files. Each contributes two observations of the same 16-mer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short-left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_2"
                    },
                    "value": {
                      "class": "File",
                      "location": "short-right.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": 50
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_2"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "trim",
            "label": "Remove unsupported read ends",
            "doc": "Supply long reads and an assembly or short-read reference, then enable trimming. A supported interior can produce a shortened record with the original comment and matching quality slice.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "trim"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "trim"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply long reads and an assembly or short-read reference, then enable trimming. A supported interior can produce a shortened record with the original comment and matching quality slice.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "alongside-split",
                "doc": "Trim ends and split the internal seven-base gap. Read the two child sequences from stdout and the zero-based ranges from stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": 7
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
                "key": "select-trim",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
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
                                "input": "short_1"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "short_2"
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
                                "input": "trim"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "trim"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "split",
            "label": "Split at a long unsupported run",
            "doc": "Supply long reads, a reference and the minimum unsupported run length. Splitting alone can retain shorter unsupported terminal stretches. Child names report 1-based inclusive positions in the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "split"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "split"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply long reads, a reference and the minimum unsupported run length. Splitting alone can retain shorter unsupported terminal stretches. Child names report 1-based inclusive positions in the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": 7
                  }
                ]
              },
              {
                "key": "fasta-fragments",
                "doc": "Split a FASTA read, retaining the names and comments of the resulting records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": 7
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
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
                                "input": "short_1"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "short_2"
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "split"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "report-scores",
            "label": "Inspect the raw qualities and ranking table",
            "doc": "Enable verbose reporting with a real filtering operation. Read the first per-read block for threshold values, the second table for normalized ranking, and stdout for which reads survived.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "window_size"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "verbose"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "window_size"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable verbose reporting with a real filtering operation. Read the first per-read block for threshold values, the second table for normalized ranking, and stdout for which reads survived.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "min_window_q"
                    },
                    "value": 90
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-read",
                "doc": "With a single input read the length filter still works and normalized quality and final ranking columns can print nan.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "same.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 1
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
                "key": "select-report-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "verbose"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "verbose"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Retained reads",
            "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form covers this release's filtering options and both streams. File contents, duplicate read IDs, usable reference k-mers, raw decimal grammar and cross-record ranking are runtime properties. The literal-value form supports decimal unit suffixes and precise decimal spelling. The tested reference runner rendered the numeric value 1e-7 as 0.0000001. Filtlong rejects a literal exponent token."
        }
      },
      "stderr": "filtlong.stderr",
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
      "id": "#filter-tokens",
      "class": "CommandLineTool",
      "label": "Filter with native units and exact decimal tokens",
      "doc": "Use this form to preserve literal decimal spelling, including mixed unitless counts and decimal unit suffixes such as 1.5kb. Supply one named FASTQ or reference-supported FASTA file and at least one threshold or manipulation. Specify the native executable explicitly in the package invocation. Long options take a separate value token. Files must be readable twice. A hyphen is a literal filename. The input format and reference k-mer contents are checked at run time.",
      "baseCommand": [
        "taf-filtlong",
        "filtlong"
      ],
      "inputs": [
        {
          "id": "target_bases",
          "label": "Total bases to retain",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--target_bases",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep the highest-scoring whole reads or retained fragments until their cumulative length reaches the budget.\nValue: Positive number of bases. Enter the native token exactly. Decimal units k/kb, m/mb and g/gb are case-insensitive and scale by 1,000, one million and one billion. Fractions are truncated after scaling.\nIf omitted: No absolute output budget applies.\nConditions: The last selected record may take the total past this target. When a percentage is also supplied Filtlong uses the smaller target. The upstream parser converts through floating point before casting very large counts.\nExample: Pass --target_bases .034kb.",
          "taffish:cli": {
            "origin": "local",
            "long": "--target_bases",
            "short": "-t"
          }
        },
        {
          "id": "keep_percent",
          "label": "Percentage of original bases",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--keep_percent",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Calculate a base budget from the length of every original input record before hard filters or trimming.\nValue: Percentage strictly between 0 and 100. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: No percentage budget applies.\nConditions: The product is truncated to a whole base. A small positive percentage can give a zero-base target. Filtlong keeps whole surviving records.\nExample: Pass --keep_percent 40.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep_percent",
            "short": "-p"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum retained length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--min_length",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard records shorter than this many bases, including fragments formed by trimming or splitting.\nValue: A positive base count within the signed 32-bit range. Enter the native token exactly. Decimal units k/kb, m/mb and g/gb are case-insensitive and scale by 1,000, one million and one billion. Fractions are truncated after scaling.\nIf omitted: No lower length cutoff applies.\nConditions: Equality passes. If the minimum exceeds the maximum, the run can return an empty stream.\nExample: Pass --min_length .0249KB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_length",
            "short": "-l"
          }
        },
        {
          "id": "max_length",
          "label": "Maximum retained length",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--max_length",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard records longer than this many bases.\nValue: A positive base count within the signed 32-bit range. Enter the native token exactly. Decimal units k/kb, m/mb and g/gb are case-insensitive and scale by 1,000, one million and one billion. Fractions are truncated after scaling.\nIf omitted: No upper length cutoff applies.\nConditions: Equality passes. A maximum length and a total base budget measure different quantities.\nExample: Pass --max_length .02499k.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_length",
            "short": "-L"
          }
        },
        {
          "id": "min_mean_q",
          "label": "Minimum average base quality",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--min_mean_q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter each read or fragment by the average of its unnormalized per-base qualities.\nValue: Positive percentage. The raw mean normally lies from 0 to 100. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: No mean-quality cutoff applies.\nConditions: Without a usable reference, FASTQ supplies Phred+33 probabilities. With a usable reference the score measures coverage by matching 16-mers. Values above 100 are accepted and can discard every read.\nExample: Pass --min_mean_q 80.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_mean_q",
            "short": "-q"
          }
        },
        {
          "id": "min_window_q",
          "label": "Minimum worst-window quality",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--min_window_q",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Reject a read if its least-supported sliding window falls below the threshold.\nValue: Positive percentage on the raw quality scale. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: No window-quality cutoff applies.\nConditions: Use window_size to set the window length. A read no longer than the window uses its whole-read mean. Equality passes.\nExample: Pass --min_window_q 90.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_window_q"
          }
        },
        {
          "id": "assembly",
          "label": "Reference assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--assembly",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Collect forward and reverse-complement 16-mers from a reference assembly for per-base scoring and read manipulation.\nValue: One readable reference FASTA file.\nIf omitted: Short-reference slots can still provide reference 16-mers. With no usable reference, FASTQ uses its qualities.\nConditions: FASTA long reads require a nonempty reference set. A short or incomplete reference can penalize uncovered sequence. Assembly and short-read references can be combined.\nExample: Pass --assembly ref.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--assembly",
            "short": "-a"
          }
        },
        {
          "id": "short_1",
          "label": "First short-read reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--short_1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add short-read evidence to the reference k-mer set. This slot also accepts a single unpaired reference file.\nValue: One short-read FASTQ file, conventionally read 1 of a pair.\nIf omitted: The remaining reference slots and assembly are still available.\nConditions: The parser accepts either slot alone. Counts accumulate across supplied files. The release uses a Bloom filter and a threshold of four observations for short-read k-mers.\nExample: Pass --short_1 short4.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--short_1",
            "short": "-1"
          }
        },
        {
          "id": "short_2",
          "label": "Second short-read reference",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--short_2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add another source of short-read k-mers, or use this slot on its own.\nValue: One short-read FASTQ file, conventionally read 2 of a pair.\nIf omitted: Scoring can use an assembly or the first short-read file.\nConditions: Short files contribute to the same set. Pair identifiers are not joined. At least one filter or manipulation must accompany the references.\nExample: Pass --short_2 short-right.fq.",
          "taffish:cli": {
            "origin": "local",
            "long": "--short_2",
            "short": "-2"
          }
        },
        {
          "id": "length_weight",
          "label": "Length contribution to ranking",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--length_weight",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the contribution of the length score to the weighted ranking.\nValue: Nonnegative relative weight. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: The native weight is 1.\nConditions: The length score reaches 50 at 5,000 bases. Hard length cutoffs still apply when this weight is zero.\nExample: Pass --length_weight 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "mean_q_weight",
          "label": "Mean-quality contribution to ranking",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--mean_q_weight",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Scale the influence of the normalized mean quality in the geometric mean used to rank reads.\nValue: Nonnegative relative weight. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: The native weight is 1.\nConditions: A weight is independent of the raw mean-quality cutoff. When input qualities have no variation the normalized score can display nan.\nExample: Pass --mean_q_weight 0.5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mean_q_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "window_q_weight",
          "label": "Worst-window contribution to ranking",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--window_q_weight",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Adjust the penalty from window quality relative to mean quality when ranking retained reads.\nValue: Nonnegative relative weight. Enter ordinary decimal digits with an optional decimal point. Exponent notation and a leading sign are rejected.\nIf omitted: The native weight is 1.\nConditions: Zero suppresses this ranking penalty. Setting all weights to zero is accepted and can give undefined rankings.\nExample: Pass --window_q_weight 0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--window_q_weight"
          },
          "taffish:nativeDefault": {
            "doc": "The native weight is 1."
          }
        },
        {
          "id": "window_size",
          "label": "Length of the quality window",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--window_size"
          },
          "doc": "Purpose: Choose the number of consecutive bases used to compute each window mean.\nValue: Positive integer in bases.\nIf omitted: The native window length is 250 bases.\nConditions: The worst window contributes to the ranking and to min_window_q when that cutoff is set. Window size alone does not select a filter.\nExample: Pass --window_size 4.",
          "taffish:cli": {
            "origin": "local",
            "long": "--window_size"
          },
          "taffish:nativeDefault": {
            "doc": "The native window length is 250 bases."
          }
        },
        {
          "id": "trim",
          "label": "Trim unsupported ends",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--trim"
          },
          "doc": "Purpose: Remove unsupported terminal bases around reference-supported sequence and evaluate the resulting fragment.\nValue: A switch with no value.\nIf omitted: The original ends stay in place unless a split also removes an end run.\nConditions: Supply an assembly or at least one short-read reference. A reference with no usable k-mers does not provide trim boundaries.\nExample: Enable --trim on a filtering job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--trim"
          }
        },
        {
          "id": "split",
          "label": "Split at unsupported runs",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--split",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Cut at consecutive bases outside matching reference 16-mers when the run reaches this length.\nValue: Positive number of consecutive bases within the signed 32-bit range. Enter the native token exactly. Decimal units k/kb, m/mb and g/gb are case-insensitive and scale by 1,000, one million and one billion. Fractions are truncated after scaling.\nIf omitted: No split-length operation is applied.\nConditions: Supply an assembly or short-read reference. Trimming may be combined with splitting. If cuts yield child records, their identifiers carry 1-based inclusive coordinates.\nExample: Pass --split .007KB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--split"
          }
        },
        {
          "id": "verbose",
          "label": "Report per-read scores",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Write raw per-read length, mean and worst-window quality, followed by a normalized ranking table, to stderr.\nValue: A switch with no value.\nIf omitted: Write ordinary progress messages without the per-read tables.\nConditions: Select a filter or manipulation as well. Inspect the raw values above the table to interpret min_mean_q and min_window_q.\nExample: Enable --verbose on a filtering job.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose"
          }
        },
        {
          "id": "reads",
          "label": "Long reads to filter",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 17,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read this named input twice and emit surviving records in original order.\nValue: One plain or gzip-compressed file containing only FASTQ or only FASTA. Use unique read names before the first whitespace.\nIf omitted: Analysis requires a positional input file.\nConditions: Use a readable file that can be reopened. Plain '-' is treated as a filename. FASTA requires usable external reference 16-mers.\nExample: Select reads.fq as the final positional file."
        }
      ],
      "stdout": "retained.reads",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval.",
          "outputBinding": {
            "glob": "retained.reads"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads.",
          "outputBinding": {
            "glob": "filtlong.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. This invocation reads named files or takes no data."
        },
        "stdout": {
          "role": "data",
          "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "All documented native results fit the two captured streams for this invocation."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Native filtering, manipulation, score output and rejection cases on the two pinned images with artificial inputs."
          ],
          "evidence": "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json"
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
            "key": "reads",
            "label": "Long reads",
            "inputs": [
              {
                "input": "reads"
              }
            ]
          },
          {
            "key": "cutoffs",
            "label": "Filtering and base budgets",
            "inputs": [
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              }
            ]
          },
          {
            "key": "reference",
            "label": "Reference files",
            "inputs": [
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              }
            ]
          },
          {
            "key": "scores",
            "label": "Scoring and diagnostics",
            "inputs": [
              {
                "input": "window_size"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "verbose"
              }
            ]
          },
          {
            "key": "edits",
            "label": "Read manipulation",
            "inputs": [
              {
                "input": "trim"
              },
              {
                "input": "split"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "choose-action",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "target_bases"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_length"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "max_length"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "split"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "keep_percent"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_mean_q"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "min_window_q"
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
                        "input": "trim"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "trim"
                      },
                      "value": true
                    }
                  ]
                }
              ]
            },
            "doc": "Select at least one length, quality or base-budget threshold, trimming or splitting. References, weights, the window length and verbose reporting alone cannot start a filtering job.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "trim-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "short_1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_2"
                  }
                }
              ]
            },
            "doc": "Supply at least one assembly or short-read reference for trim.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "trim"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "trim"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "split-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "short_1"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "short_2"
                  }
                }
              ]
            },
            "doc": "Supply at least one assembly or short-read reference for split.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "value-target-bases",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "target_bases"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "target_bases"
              }
            }
          },
          {
            "key": "value-min-length",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "min_length"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_length"
              }
            }
          },
          {
            "key": "value-max-length",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "max_length"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_length"
              }
            }
          },
          {
            "key": "value-split",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "split"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "split"
              }
            }
          },
          {
            "key": "value-keep-percent",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "keep_percent"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "keep_percent"
              }
            }
          },
          {
            "key": "value-min-mean-q",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "min_mean_q"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_mean_q"
              }
            }
          },
          {
            "key": "value-min-window-q",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "min_window_q"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_window_q"
              }
            }
          },
          {
            "key": "value-length-weight",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "length_weight"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "length_weight"
              }
            }
          },
          {
            "key": "value-mean-q-weight",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "mean_q_weight"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "mean_q_weight"
              }
            }
          },
          {
            "key": "value-window-q-weight",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "window_q_weight"
              },
              "value": ""
            },
            "doc": "Supply a nonempty native token. The Filtlong parser checks its spelling and numeric range.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window_q_weight"
              }
            }
          },
          {
            "key": "value-window-size",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "window_size"
              },
              "value": 0
            },
            "doc": "Supply a strictly positive value for this cutoff, budget or length.",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "window_size"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "length",
            "label": "Keep reads in a length range",
            "doc": "Supply a named FASTQ and at least one length bound. A bound includes its endpoint. FASTA also works when a nonempty reference set is available.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "min_length"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "min_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a named FASTQ and at least one length bound. A bound includes its endpoint. FASTA also works when a nonempty reference set is available.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": "32"
                  }
                ]
              },
              {
                "key": "both-limits",
                "doc": "Keep both 24-base records in input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": ".0249KB"
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": ".02499k"
                  }
                ]
              },
              {
                "key": "gzip",
                "doc": "Filter a gzip input by length and raw mean quality. Stdout is plain FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": "20"
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "90"
                  }
                ]
              },
              {
                "key": "empty-output",
                "doc": "These individually valid cutoffs have an empty intersection. Expect a successful empty data file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": "100"
                  },
                  {
                    "ref": {
                      "input": "max_length"
                    },
                    "value": "1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-length",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "min_length"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "max_length"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "fastq-quality",
            "label": "Filter FASTQ by its own qualities",
            "doc": "Choose this for a named FASTQ and a mean or worst-window cutoff without an external reference. A whole-read average may mask a poor four-base window.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose this for a named FASTQ and a mean or worst-window cutoff without an external reference. A whole-read average may mask a poor four-base window.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "80"
                  }
                ]
              },
              {
                "key": "worst-window",
                "doc": "Require 90% in the worst four-base window. Inspect the raw and normalized tables on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_window_q"
                    },
                    "value": "90"
                  },
                  {
                    "ref": {
                      "input": "window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "above-range",
                "doc": "A raw mean threshold above 100 is accepted. This input yields an empty FASTQ.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "101"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fastq-quality",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "any",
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
                                  "input": "short_1"
                                }
                              },
                              {
                                "op": "defined",
                                "ref": {
                                  "input": "short_2"
                                }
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
                                "input": "min_mean_q"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "min_window_q"
                              }
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "budget",
            "label": "Keep the highest-ranked records within a base budget",
            "doc": "Choose an absolute base count or a percentage of all original bases. If both are supplied the smaller target governs. Selection keeps whole records, including the record that reaches the target, then prints them in input order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "target_bases"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an absolute base count or a percentage of all original bases. If both are supplied the smaller target governs. Selection keeps whole records, including the record that reaches the target, then prints them in input order.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": ".034kb"
                  }
                ]
              },
              {
                "key": "percent",
                "doc": "Combine a length cutoff with 40% of the 92 original bases. Stderr reports a target of 36 bp.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": "24"
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": "40"
                  }
                ]
              },
              {
                "key": "smaller-budget",
                "doc": "Set both budgets. The 32-base cap selects the single 32-base record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": ".000000032GB"
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": "50"
                  }
                ]
              },
              {
                "key": "weights",
                "doc": "Choose the relative influence of length, normalized mean and worst-window quality when ranking the four reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "target_bases"
                    },
                    "value": "32"
                  },
                  {
                    "ref": {
                      "input": "length_weight"
                    },
                    "value": "2"
                  },
                  {
                    "ref": {
                      "input": "mean_q_weight"
                    },
                    "value": "0.5"
                  },
                  {
                    "ref": {
                      "input": "window_q_weight"
                    },
                    "value": "0"
                  }
                ]
              },
              {
                "key": "small-percent",
                "doc": "A small positive fraction of this input rounds down to a zero-base budget.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "keep_percent"
                    },
                    "value": "0.1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-budget",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "target_bases"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "keep_percent"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "assembly-reference",
            "label": "Score reads against an assembly",
            "doc": "Choose this for a named reference assembly and at least one filtering or manipulation operation. Coverage by the reference's 16-mers supplies per-base qualities. FASTA long reads require a nonempty reference set.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose this for a named reference assembly and at least one filtering or manipulation operation. Coverage by the reference's 16-mers supplies per-base qualities. FASTA long reads require a nonempty reference set.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              },
              {
                "key": "gzip-fasta",
                "doc": "Read gzipped FASTA and return uncompressed FASTA with the retained identifier and comment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              },
              {
                "key": "combined-references",
                "doc": "Combine assembly and short-read evidence for the same input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short3.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "assembly"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "short-reference",
            "label": "Score reads with one or two short-read files",
            "doc": "Supply either short-reference slot or both and select a cutoff or manipulation. The two files add observations to one k-mer set. Filtlong does not need matching pair names. For FASTA, the set must contain usable 16-mers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "short_1"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "short_1"
              },
              {
                "input": "min_mean_q"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply either short-reference slot or both and select a cutoff or manipulation. The two files add observations to one k-mer set. Filtlong does not need matching pair names. For FASTA, the set must contain usable 16-mers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short4.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              },
              {
                "key": "second-only",
                "doc": "Supply only the second slot with four observations of the artificial reference k-mer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_2"
                    },
                    "value": {
                      "class": "File",
                      "location": "short4.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              },
              {
                "key": "two-files",
                "doc": "Use two distinct artificial short-read files. Each contributes two observations of the same 16-mer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_1"
                    },
                    "value": {
                      "class": "File",
                      "location": "short-left.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_2"
                    },
                    "value": {
                      "class": "File",
                      "location": "short-right.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_mean_q"
                    },
                    "value": "50"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-short-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_1"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "short_2"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "trim",
            "label": "Remove unsupported read ends",
            "doc": "Supply long reads and an assembly or short-read reference, then enable trimming. A supported interior can produce a shortened record with the original comment and matching quality slice.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "trim"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "split"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "trim"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply long reads and an assembly or short-read reference, then enable trimming. A supported interior can produce a shortened record with the original comment and matching quality slice.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "alongside-split",
                "doc": "Trim ends and split the internal seven-base gap. Read the two child sequences from stdout and the zero-based ranges from stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "trim"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": ".007KB"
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
                "key": "select-trim",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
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
                                "input": "short_1"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "short_2"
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
                                "input": "trim"
                              }
                            },
                            {
                              "op": "eq",
                              "ref": {
                                "input": "trim"
                              },
                              "value": true
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "split",
            "label": "Split at a long unsupported run",
            "doc": "Supply long reads, a reference and the minimum unsupported run length. Splitting alone can retain shorter unsupported terminal stretches. Child names report 1-based inclusive positions in the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "split"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "window_size"
              },
              {
                "input": "trim"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "assembly"
              },
              {
                "input": "split"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply long reads, a reference and the minimum unsupported run length. Splitting alone can retain shorter unsupported terminal stretches. Child names report 1-based inclusive positions in the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": "7"
                  }
                ]
              },
              {
                "key": "fasta-fragments",
                "doc": "Split a FASTA read, retaining the names and comments of the resulting records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "segments.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": "7"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-split",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "any",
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
                                "input": "short_1"
                              }
                            },
                            {
                              "op": "defined",
                              "ref": {
                                "input": "short_2"
                              }
                            }
                          ]
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "split"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "report-scores",
            "label": "Inspect the raw qualities and ranking table",
            "doc": "Enable verbose reporting with a real filtering operation. Read the first per-read block for threshold values, the second table for normalized ranking, and stdout for which reads survived.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reads"
              },
              {
                "input": "window_size"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "verbose"
              },
              {
                "input": "target_bases"
              },
              {
                "input": "keep_percent"
              },
              {
                "input": "min_length"
              },
              {
                "input": "max_length"
              },
              {
                "input": "min_mean_q"
              },
              {
                "input": "assembly"
              },
              {
                "input": "short_1"
              },
              {
                "input": "short_2"
              },
              {
                "input": "length_weight"
              },
              {
                "input": "mean_q_weight"
              },
              {
                "input": "window_q_weight"
              },
              {
                "input": "trim"
              },
              {
                "input": "split"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "window_size"
              },
              {
                "input": "min_window_q"
              },
              {
                "input": "verbose"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable verbose reporting with a real filtering operation. Read the first per-read block for threshold values, the second table for normalized ranking, and stdout for which reads survived.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "window_size"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "min_window_q"
                    },
                    "value": "90"
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "single-read",
                "doc": "With a single input read the length filter still works and normalized quality and final ranking columns can print nan.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "same.fq"
                    }
                  },
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": "1"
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
                "key": "select-report-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reads"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "verbose"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "verbose"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
                  "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Retained reads",
            "doc": "Read retained records in their original order from stdout, collected as retained.reads. Input FASTQ produces plain FASTQ, input FASTA produces plain FASTA, even from a gzip input. The stream may be empty. Full surviving records retain their IDs and comments. Child records carry the start and end of the retained interval.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Standard error",
            "doc": "Read progress and parsing errors from filtlong.stderr. With --verbose the per-read length, raw mean and worst-window quality precede the normalized ranking table. A base-budget target on stderr can differ from the actual sum of lengths in retained.reads.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/arguments.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/read.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/main.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/source/upstream/src/kmers.cpp",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/native-02/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/metrics-01/result.json",
              "../../../../../../logs/bio/tools/filtlong/0.3.1-r1/rev-1/SOURCE-NOTES.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The form covers this release's filtering options and both streams. File contents, duplicate read IDs, usable reference k-mers, raw decimal grammar and cross-record ranking are runtime properties. The profile cannot convert native quantity strings into numbers for range comparisons. All literal values are passed unchanged to the native parser."
        }
      },
      "stderr": "filtlong.stderr",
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
