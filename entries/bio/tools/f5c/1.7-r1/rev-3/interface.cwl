{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 3,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The packaged CPU executable f5c dispatches to index, call-methylation, meth-freq, eventalign, freq-merge and resquiggle. The package guide, the v1.7 dispatcher, per-command native help and six tested file-processing paths establish ownership. Only f5c commands are described here. The packaging smoke script and external preparation tools are excluded.",
  "taffish:app": {
    "repository": "https://github.com/taffish/f5c",
    "name": "f5c",
    "version": "1.7-r1",
    "command": "taf-f5c"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an f5c task",
      "doc": "Use index to prepare signal access, call-methylation to produce per-read calls, meth-freq to aggregate calls, freq-merge to combine frequency tables, eventalign to map signal events to a reference, or resquiggle for read-space coordinates. Use taf-f5c f5c followed by the subcommand. POD5 and GPU execution are outside this release.",
      "baseCommand": [
        "taf-f5c",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The package guide gives the input preparation, command choices and wrapper syntax.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The package guide gives the input preparation, command choices and wrapper syntax."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#preview",
            "#native-menu",
            "#native-version",
            "#index",
            "#call-methylation",
            "#meth-freq",
            "#eventalign",
            "#freq-merge",
            "#resquiggle",
            "#meth-freq-stdin"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Read the package guide",
            "doc": "Open the packaging guide and select the task appropriate to the available inputs.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the packaging guide and select the task appropriate to the available inputs.",
                "completeness": "complete",
                "values": [],
                "context": {
                  "stdin": {
                    "provided": false
                  }
                }
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The package guide gives the input preparation, command choices and wrapper syntax.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "label": "Read the packaging version",
      "doc": "Use the host wrapper to identify the App, packaging revision and repository.",
      "baseCommand": [
        "taf-f5c",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The report identifies f5c 1.7-r1.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The report identifies f5c 1.7-r1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the packaging version",
            "doc": "Use the host wrapper to identify the App, packaging revision and repository.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the host wrapper to identify the App, packaging revision and repository.",
                "completeness": "complete",
                "values": [],
                "context": {
                  "stdin": {
                    "provided": false
                  }
                }
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The report identifies f5c 1.7-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default runner command",
      "doc": "Print the generated runner shell without launching f5c. For an option-leading preview, use the explicit f5c program name. With --compile -- --version the separator is present in the printed native argv.",
      "baseCommand": [
        "taf-f5c",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The generated shell selects the package image and runs f5c.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The generated shell selects the package image and runs f5c."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview the default runner command",
            "doc": "Print the generated runner shell without launching f5c. For an option-leading preview, use the explicit f5c program name. With --compile -- --version the separator is present in the printed native argv.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the generated runner shell without launching f5c. For an option-leading preview, use the explicit f5c program name. With --compile -- --version the separator is present in the printed native argv.",
                "completeness": "complete",
                "values": [],
                "context": {
                  "stdin": {
                    "provided": false
                  }
                }
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The generated shell selects the package image and runs f5c.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "label": "Browse the f5c v1.7 commands",
      "doc": "Read the native menu for the six subcommands. The packaged alternate spelling taf-f5c -- --help reaches the same report. Use a subcommand's own help to inspect its options.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The usage heading and six command names appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The usage heading and six command names appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#index",
            "#call-methylation",
            "#meth-freq",
            "#eventalign",
            "#freq-merge",
            "#resquiggle"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Browse the f5c v1.7 commands",
            "doc": "Read the native menu for the six subcommands. The packaged alternate spelling taf-f5c -- --help reaches the same report. Use a subcommand's own help to inspect its options.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native menu for the six subcommands. The packaged alternate spelling taf-f5c -- --help reaches the same report. Use a subcommand's own help to inspect its options.",
                "completeness": "complete",
                "values": [],
                "context": {
                  "stdin": {
                    "provided": false
                  }
                }
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The usage heading and six command names appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "label": "Read the upstream version",
      "doc": "Query the f5c executable in the package. The packaged alternate spelling taf-f5c -- --version returns the same version line.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native line is F5C 1.7.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The native line is F5C 1.7."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read the upstream version",
            "doc": "Query the f5c executable in the package. The packaged alternate spelling taf-f5c -- --version returns the same version line.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "context": {
              "stdin": "unused",
              "doc": "This query takes no data."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Query the f5c executable in the package. The packaged alternate spelling taf-f5c -- --version returns the same version line.",
                "completeness": "complete",
                "values": [],
                "context": {
                  "stdin": {
                    "provided": false
                  }
                }
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native line is F5C 1.7.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "id": "#index",
      "class": "CommandLineTool",
      "label": "Build reads and signal indices",
      "doc": "Use FAST5 directories, path-bearing read headers, or a SLOW5/BLOW5 signal file with a matching FASTQ/FASTA. The program writes beside its input paths. For native use, keep these sibling files with the reads and signals. A CWL runner may stage inputs in a temporary or read-only location. Preserve the writable input tree when these side products are needed.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "index"
      ],
      "inputs": [
        {
          "id": "directory",
          "label": "FAST5 directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Find FAST5 signal files beneath a directory.\nValue: A directory of FAST5 files. The native option can be repeated for additional directories.\nIf omitted: The indexer uses paths in read headers or the other supplied signal source.\nConditions: Ignored when --slow5 is supplied. Keep the discovered paths reachable during later FAST5 operations.\nExample: Pass -d fast5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d",
            "long": "--directory"
          }
        },
        {
          "id": "sequencing_summary",
          "label": "Sequencing summary",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the read-to-FAST5 filename hints from a sequencing summary.\nValue: A tab-delimited file with read_id and filename or filename_fast5 columns.\nIf omitted: The indexer can search the FAST5 directories.\nConditions: Use with FAST5 and one I/O process. Native -s can be repeated.\nExample: Pass -s sequencing-summary.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--sequencing-summary-file"
          }
        },
        {
          "id": "summary_files",
          "label": "List of summary files",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read multiple sequencing summary paths from a file.\nValue: One locally accessible summary filename per line.\nIf omitted: Use only the directly supplied summaries, or scan FAST5 headers.\nConditions: The embedded filenames must resolve inside the process working environment. The SLOW5 and parallel FAST5 paths ignore summaries.\nExample: Pass -f summaries.txt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--summary-fofn"
          }
        },
        {
          "id": "signals",
          "label": "SLOW5 or BLOW5 signals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--slow5",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read raw signals from one SLOW5 or BLOW5 file.\nValue: A matching local SLOW5 or BLOW5 file.\nIf omitted: For index, calling and event alignment, use the FAST5 path information instead.\nConditions: The .idx sibling is created by index unless skipped. Prepare it for read-only downstream staging.\nExample: Pass --slow5 signals.blow5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--slow5"
          }
        },
        {
          "id": "skip_signal_index",
          "label": "Skip the SLOW5 index",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--skip-slow5-idx"
          },
          "doc": "Purpose: Build the reads database without creating the SLOW5 .idx sibling.\nValue: Enable the switch without an argument.\nIf omitted: The SLOW5 index is built.\nConditions: Only effective when --slow5 is present. An existing .idx stays available if the caller has prepared one.\nExample: Enable --skip-slow5-idx.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-slow5-idx"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker count for this operation.\nValue: A positive integer number of threads.\nIf omitted: The built-in setting is 4 threads before a profile or other option overrides it.\nConditions: For index this sets BGZF compression threads. For signal analysis it sets processing threads.\nExample: Pass -t 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "io_workers",
          "label": "FAST5 I/O processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--iop"
          },
          "doc": "Purpose: Set the number of processes that read FAST5 files.\nValue: A positive number of processes.\nIf omitted: One I/O process is used.\nConditions: This setting has no effect on SLOW5/BLOW5. For FAST5 index with more than one I/O process, summary hints are ignored.\nExample: Pass --iop 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iop"
          }
        },
        {
          "id": "verbose",
          "label": "Index verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Set the indexer's diagnostic level.\nValue: An integer following --verbose or -v.\nIf omitted: The indexer starts at level 1.\nConditions: Both spellings take a numeric operand in this release. The diagnostics go to stderr.\nExample: Pass --verbose 2.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "reads",
          "label": "Basecalled reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Build companion indices beside this input.\nValue: FASTA or FASTQ basecalls with stable read identifiers.\nIf omitted: No reads file is selected and index reports a usage error.\nConditions: Supply one existing file in a writable directory and retain the resulting siblings. FAST5 discovery also accepts a .fast5 path as the last header-comment word.\nExample: Pass reads.fasta as a positional path."
        },
        {
          "id": "help",
          "label": "Read index help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native command reports progress on stderr. The indices are sibling files on disk.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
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
          "doc": "The native command reports progress on stderr. The indices are sibling files on disk."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form accepts one direct FAST5 directory and one direct sequencing summary. The native -d and -s options can each be repeated. Use -f for a file of summary paths."
        ],
        "missingOutputs": [
          "The indexer has no output-directory option. The profile keeps native sibling indices as documented side effects. Retrieve them from the writable input tree."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout"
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
                "input": "directory"
              },
              {
                "input": "sequencing_summary"
              },
              {
                "input": "summary_files"
              },
              {
                "input": "signals"
              },
              {
                "input": "skip_signal_index"
              },
              {
                "input": "threads"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "verbose"
              },
              {
                "input": "reads"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "io_workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "io_workers"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "io_workers"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read index help",
            "doc": "List options for this subcommand. Read usage on stdout.",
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
                "doc": "List options for this subcommand. Read usage on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "slow5",
            "label": "Index SLOW5 or BLOW5",
            "doc": "Supply matching reads and signal. Retain the three reads siblings and the .idx beside the signal file.",
            "kind": "generation",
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
                "input": "signals"
              },
              {
                "input": "skip_signal_index"
              },
              {
                "input": "threads"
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
                "input": "signals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply matching reads and signal. Retain the three reads siblings and the .idx beside the signal file.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  }
                ]
              },
              {
                "key": "skip",
                "doc": "Build only the reads siblings when the signal index is managed separately.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "skip_signal_index"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-slow5",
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
                        "input": "signals"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "read-indices",
              "signal-indices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "fast5",
            "label": "Index a FAST5 directory",
            "doc": "Supply basecalls and a directory of matching FAST5s. Preserve the paths written into .index.readdb.",
            "kind": "generation",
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
                "input": "directory"
              },
              {
                "input": "sequencing_summary"
              },
              {
                "input": "summary_files"
              },
              {
                "input": "threads"
              },
              {
                "input": "io_workers"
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
                "input": "directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply basecalls and a directory of matching FAST5s. Preserve the paths written into .index.readdb.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fast5"
                    }
                  }
                ]
              },
              {
                "key": "summary",
                "doc": "Use filename and read_id columns from a sequencing summary.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fast5"
                    }
                  },
                  {
                    "ref": {
                      "input": "sequencing_summary"
                    },
                    "value": {
                      "class": "File",
                      "location": "sequencing-summary.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "io_workers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "list",
                "doc": "Use the paths in a summary list with a single I/O worker.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "fast5"
                    }
                  },
                  {
                    "ref": {
                      "input": "summary_files"
                    },
                    "value": {
                      "class": "File",
                      "location": "summaries.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fast5",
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
                        "input": "directory"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "signals"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "read-indices",
              "signal-indices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "header-paths",
            "label": "Index reads carrying FAST5 paths",
            "doc": "The final space-delimited token of each read header comment supplies the path ending in .fast5. Retain these paths.",
            "kind": "generation",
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
                "input": "threads"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "verbose"
              }
            ],
            "common": [
              {
                "input": "reads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The final space-delimited token of each read header comment supplies the path ending in .fast5. Retain these paths.",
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
                      "location": "linked.fasta"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-header-paths",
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
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "directory"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "signals"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "read-indices",
              "signal-indices"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native command reports progress on stderr. The indices are sibling files on disk.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "read-indices",
            "label": "Read database",
            "doc": "Read the BGZF .index, .index.fai and .index.gzi beside the reads path. Reuse the same basename for downstream callers.",
            "kind": "side-effect",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "signal-indices",
            "label": "Signal lookup files",
            "doc": "FAST5 creates reads.index.readdb with paths to signal files. SLOW5 creates its .idx beside the signal file unless explicitly skipped.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/index/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/index.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/wrapper-01/result.json"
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
      "id": "#call-methylation",
      "class": "CommandLineTool",
      "label": "Call per-read methylation",
      "doc": "Produce per-read, grouped methylation likelihood records in reference coordinates. Supply basecalls with their f5c indices, a coordinate-sorted indexed BAM and its matching FASTA. Choose a SLOW5/BLOW5 file or retain a FAST5 read map whose paths resolve within the container.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "call-methylation"
      ],
      "inputs": [
        {
          "id": "profile",
          "label": "Processing profile",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load a named set of batch and worker settings.\nValue: A packaged preset such as laptop, desktop or hpc, or a path to a seven-number local profile file.\nIf omitted: Use the built-in settings.\nConditions: The parser applies a profile when it encounters -x. This form emits it before separate worker and batch overrides.\nExample: Pass -x laptop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--profile"
          }
        },
        {
          "id": "reads",
          "label": "Indexed basecalls",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the basecalled reads used for the alignment.\nValue: The original FASTA/FASTQ with .index, .index.fai and .index.gzi adjacent.\nIf omitted: The native program requires basecalls.\nConditions: Read IDs must match the BAM and signal data. FAST5 also uses .index.readdb with resolvable signal paths.\nExample: Pass -r reads.fasta.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".index",
              "required": true
            },
            {
              "pattern": ".index.fai",
              "required": true
            },
            {
              "pattern": ".index.gzi",
              "required": true
            },
            {
              "pattern": ".index.readdb",
              "required": false
            }
          ]
        },
        {
          "id": "alignments",
          "label": "Sorted alignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map read identifiers and coordinates to the reference.\nValue: A coordinate-sorted BAM with a usable BAM index. The supplied example uses reads.sorted.bam.bai.\nIf omitted: The native program requires alignments.\nConditions: Use the same reference and the read IDs in the basecall and signal files.\nExample: Pass -b reads.sorted.bam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--bam"
          },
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
            }
          ]
        },
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference bases used by the BAM.\nValue: A local FASTA with matching contig names and lengths. Supply .fai for read-only staging.\nIf omitted: The native program requires a reference.\nConditions: Contig names must match the BAM. A missing contig stops processing. The loader can create .fai when the directory is writable.\nExample: Pass -g ref.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--genome"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "signals",
          "label": "SLOW5 or BLOW5 signals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--slow5",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read raw signals from one SLOW5 or BLOW5 file.\nValue: A matching local SLOW5 or BLOW5 file.\nIf omitted: For index, calling and event alignment, use the FAST5 path information instead.\nConditions: The .idx sibling is created by index unless skipped. Prepare it for read-only downstream staging.\nExample: Pass --slow5 signals.blow5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--slow5"
          },
          "secondaryFiles": [
            {
              "pattern": ".idx",
              "required": false
            }
          ]
        },
        {
          "id": "region",
          "label": "Reference window or BED path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to a chosen region.\nValue: A reference range such as contig:start-end, or a local .bed path to a list of regions.\nIf omitted: Process the input BAM without a region restriction.\nConditions: Use contigs present in both BAM and reference. A custom BED path must be visible in the container.\nExample: Pass -w tig00000118:1-1000.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--window"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker count for this operation.\nValue: A positive integer number of threads.\nIf omitted: The built-in setting is 8 threads before a profile or other option overrides it.\nConditions: For index this sets BGZF compression threads. For signal analysis it sets processing threads.\nExample: Pass -t 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "batch",
          "label": "Reads per batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-K"
          },
          "doc": "Purpose: Bound the number of reads loaded in one batch.\nValue: A positive integer read count.\nIf omitted: The built-in limit is 512 reads per batch.\nConditions: The base-count limit also applies. A profile can change the starting values.\nExample: Pass -K 8.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K",
            "long": "--batchsize"
          }
        },
        {
          "id": "bases",
          "label": "Bases per batch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Bound the number of bases loaded per batch.\nValue: A positive base count, optionally scaled by decimal K, M or G.\nIf omitted: The built-in limit is 5 million bases.\nConditions: Both read-count and base-count limits apply. The native parser checks the scaled value.\nExample: Pass -B 100K.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B",
            "long": "--max-bases"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Ignore alignments below this MAPQ.\nValue: An integer BAM mapping-quality threshold.\nIf omitted: The built-in cutoff is 20.\nConditions: Check the BAM's reported qualities. A cutoff of 0 retains alignments with MAPQ 0.\nExample: Pass --min-mapq 0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "secondary",
          "label": "Include secondary mappings",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "yes",
                "no",
                "y",
                "n"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--secondary"
          },
          "doc": "Purpose: Choose whether BAM secondary alignments are eligible.\nValue: Use yes or y to include them, or no or n to skip them.\nIf omitted: Secondary mappings are omitted.\nConditions: MAPQ and other read filters still apply.\nExample: Pass --secondary yes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--secondary"
          }
        },
        {
          "id": "io_workers",
          "label": "FAST5 I/O processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--iop"
          },
          "doc": "Purpose: Set the number of processes that read FAST5 files.\nValue: A positive number of processes.\nIf omitted: One I/O process is used.\nConditions: This setting has no effect on SLOW5/BLOW5. For FAST5 index with more than one I/O process, summary hints are ignored.\nExample: Pass --iop 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iop"
          }
        },
        {
          "id": "pore",
          "label": "Pore chemistry",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "r9",
                "r10",
                "rna004"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--pore"
          },
          "doc": "Purpose: Select the chemistry used for signal interpretation.\nValue: r9, r10 or rna004. Select the value for the existing dataset.\nIf omitted: R9 is the fallback. The SLOW5 reader can detect chemistry from its header.\nConditions: This CPU package supports the documented chemistries. RNA methylation calling is unavailable.\nExample: Pass --pore r9.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pore"
          }
        },
        {
          "id": "skip_unreadable",
          "label": "Unreadable FAST5 policy",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "yes",
                "no",
                "y",
                "n"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--skip-unreadable"
          },
          "doc": "Purpose: Choose whether to skip a read whose FAST5 signal cannot be read.\nValue: Use yes or y to skip, or no or n to terminate on an unreadable signal.\nIf omitted: The default is yes.\nConditions: This is a FAST5 reading option. Check diagnostics for skipped reads.\nExample: Pass --skip-unreadable yes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-unreadable"
          }
        },
        {
          "id": "min_events",
          "label": "Minimum recalibration events",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--min-recalib-events"
          },
          "doc": "Purpose: Control the minimum event count for per-read recalibration.\nValue: A positive integer number of events.\nIf omitted: The built-in minimum is 200 events.\nConditions: Reads that fail native calibration may produce no result rows.\nExample: Pass --min-recalib-events 200.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-recalib-events"
          }
        },
        {
          "id": "nucleotide_model",
          "label": "Custom nucleotide model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--kmer-model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative nucleotide k-mer model.\nValue: A compatible f5c tabular nucleotide model with k-mer size up to 9.\nIf omitted: A built-in model is chosen using pore and molecule type.\nConditions: Use a model with the required k-mer width and columns for the existing data.\nExample: Pass --kmer-model nucleotide.model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer-model"
          }
        },
        {
          "id": "long_read_bam",
          "label": "BAM of skipped long reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--skip-ultra",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write alignments excluded by the long-read cutoff to this BAM.\nValue: A writable new or replaceable BAM filename.\nIf omitted: The program does not open a separate long-read BAM.\nConditions: Set --ultra-thresh if a different cutoff is required. This side product has no automatically promised BAI.\nExample: Pass --skip-ultra long-reads.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-ultra"
          }
        },
        {
          "id": "long_threshold",
          "label": "Long-read cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--ultra-thresh"
          },
          "doc": "Purpose: Set the read-length threshold used by --skip-ultra.\nValue: An integer number of bases.\nIf omitted: The built-in threshold is 100000 bases.\nConditions: Choose the output BAM with --skip-ultra for this filter to have an output destination.\nExample: Pass --ultra-thresh 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ultra-thresh"
          }
        },
        {
          "id": "verbose",
          "label": "Verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-v"
          },
          "doc": "Purpose: Select a level of diagnostic detail.\nValue: An integer level.\nIf omitted: The analysis and resquiggle programs start at level 0.\nConditions: Information and progress appear on stderr.\nExample: Pass -v 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash keeps stdout.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o methylation.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "methylation_model",
          "label": "Custom methylation model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--meth-model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative methylation k-mer model.\nValue: A compatible f5c methylation-model file with k-mer size up to 9.\nIf omitted: The native caller uses the built-in methylation model.\nConditions: Only the methylation caller accepts this option.\nExample: Pass --meth-model methylation.model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meth-model"
          }
        },
        {
          "id": "table_version",
          "label": "Call table version",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--meth-out-version"
          },
          "doc": "Purpose: Select the column layout for the primary TSV.\nValue: Integer 1 omits strand and 2 includes it.\nIf omitted: The caller writes version 2.\nConditions: Applies only to call-methylation.\nExample: Pass --meth-out-version 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--meth-out-version"
          }
        },
        {
          "id": "help",
          "label": "Read call-methylation help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Each retained group yields a TSV row with read ID, coordinates, likelihoods and motif count. Version 2 includes strand.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.bam"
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
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Each retained group yields a TSV row with read ID, coordinates, likelihoods and motif count. Version 2 includes strand."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Developer diagnostics are available manually via --print-events, --print-banded-aln, --print-scaling, --print-raw, --debug-break, --profile-cpu, --write-dump and --read-dump. Raw FAST5 dumps use a fixed working-directory filename. CPU packaging supplies no GPU execution."
        ],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout"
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
                "input": "profile"
              },
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "methylation_model"
              },
              {
                "input": "table_version"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "batch-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "batch"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batch"
              }
            }
          },
          {
            "key": "io_workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "io_workers"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "io_workers"
              }
            }
          },
          {
            "key": "min_events-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "min_events"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_events"
              }
            }
          },
          {
            "key": "table_version-domain",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "table_version"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "table_version"
                  },
                  "value": 2
                }
              ]
            },
            "doc": "Only output versions 1 and 2 are accepted.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table_version"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read call-methylation help",
            "doc": "List options for this subcommand. Read usage on stdout. An additional informational message about the default TSV version goes to stderr.",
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
                "doc": "List options for this subcommand. Read usage on stdout. An additional informational message about the default TSV version goes to stderr.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "help-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "version-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "slow5",
            "label": "Use SLOW5 or BLOW5",
            "doc": "Produce per-read, grouped methylation likelihood records in reference coordinates. Supply the signal file matching the basecalls.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "methylation_model"
              },
              {
                "input": "table_version"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Produce per-read, grouped methylation likelihood records in reference coordinates. Supply the signal file matching the basecalls.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  }
                ]
              },
              {
                "key": "observed",
                "doc": "Select the packaged read and use one CPU worker.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  }
                ]
              },
              {
                "key": "version-one",
                "doc": "Write the older ten-column TSV to a named file.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "table_version"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "methylation.tsv"
                  }
                ]
              },
              {
                "key": "preset",
                "doc": "Apply the laptop profile first, then the explicit thread and batch settings.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "profile"
                    },
                    "value": "laptop"
                  },
                  {
                    "ref": {
                      "input": "pore"
                    },
                    "value": "r9"
                  },
                  {
                    "ref": {
                      "input": "min_events"
                    },
                    "value": 200
                  }
                ]
              },
              {
                "key": "models",
                "doc": "Read compatible v1.7 R9 model files and restrict output to the selected region.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "tig00000118:1-1000"
                  },
                  {
                    "ref": {
                      "input": "nucleotide_model"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.model"
                    }
                  },
                  {
                    "ref": {
                      "input": "methylation_model"
                    },
                    "value": {
                      "class": "File",
                      "location": "methylation.model"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "long-reads",
                "doc": "Save alignments longer than the chosen cutoff to a separate BAM.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "long_read_bam"
                    },
                    "value": "long-reads.bam"
                  },
                  {
                    "ref": {
                      "input": "long_threshold"
                    },
                    "value": 100000
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-slow5",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "signals"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "fast5",
            "label": "Use indexed FAST5 signals",
            "doc": "Use the .index.readdb beside the reads. Its FAST5 paths must be reachable inside the container at execution time.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "methylation_model"
              },
              {
                "input": "table_version"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the .index.readdb beside the reads. Its FAST5 paths must be reachable inside the container at execution time.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  }
                ]
              },
              {
                "key": "observed",
                "doc": "Read the packaged FAST5 through its map.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "io_workers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_unreadable"
                    },
                    "value": "yes"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fast5",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "signals"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Each retained group yields a TSV row with read ID, coordinates, likelihoods and motif count. Version 2 includes strand.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "destination"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "Open the path given to -o for the primary output. Omit it or pass a dash to read stdout.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "skipped-bam",
            "label": "Skipped long-read BAM",
            "doc": "When --skip-ultra is set, the named BAM receives alignments excluded by the length criterion.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_read_bam"
              }
            }
          },
          {
            "key": "help-stdout",
            "label": "Command help",
            "doc": "The usage and options for f5c call-methylation are printed on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-help/stdout"
            ]
          },
          {
            "key": "version-stdout",
            "label": "Native version",
            "doc": "The native program prints F5C 1.7 on stdout and exits without analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/call-methylation/long-version/stdout"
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
      "id": "#eventalign",
      "class": "CommandLineTool",
      "label": "Align signal events to a reference",
      "doc": "Align raw-signal events to reference k-mers. Select ordinary event TSV, SAM, PAF, or m6Anet tabular output. Supply basecalls with their f5c indices, a coordinate-sorted indexed BAM and its matching FASTA. Choose a SLOW5/BLOW5 file or retain a FAST5 read map whose paths resolve within the container.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "eventalign"
      ],
      "inputs": [
        {
          "id": "profile",
          "label": "Processing profile",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load a named set of batch and worker settings.\nValue: A packaged preset such as laptop, desktop or hpc, or a path to a seven-number local profile file.\nIf omitted: Use the built-in settings.\nConditions: The parser applies a profile when it encounters -x. This form emits it before separate worker and batch overrides.\nExample: Pass -x laptop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--profile"
          }
        },
        {
          "id": "reads",
          "label": "Indexed basecalls",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the basecalled reads used for the alignment.\nValue: The original FASTA/FASTQ with .index, .index.fai and .index.gzi adjacent.\nIf omitted: The native program requires basecalls.\nConditions: Read IDs must match the BAM and signal data. FAST5 also uses .index.readdb with resolvable signal paths.\nExample: Pass -r reads.fasta.",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--reads"
          },
          "secondaryFiles": [
            {
              "pattern": ".index",
              "required": true
            },
            {
              "pattern": ".index.fai",
              "required": true
            },
            {
              "pattern": ".index.gzi",
              "required": true
            },
            {
              "pattern": ".index.readdb",
              "required": false
            }
          ]
        },
        {
          "id": "alignments",
          "label": "Sorted alignments",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map read identifiers and coordinates to the reference.\nValue: A coordinate-sorted BAM with a usable BAM index. The supplied example uses reads.sorted.bam.bai.\nIf omitted: The native program requires alignments.\nConditions: Use the same reference and the read IDs in the basecall and signal files.\nExample: Pass -b reads.sorted.bam.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b",
            "long": "--bam"
          },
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
            }
          ]
        },
        {
          "id": "reference",
          "label": "Reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the reference bases used by the BAM.\nValue: A local FASTA with matching contig names and lengths. Supply .fai for read-only staging.\nIf omitted: The native program requires a reference.\nConditions: Contig names must match the BAM. A missing contig stops processing. The loader can create .fai when the directory is writable.\nExample: Pass -g ref.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--genome"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "signals",
          "label": "SLOW5 or BLOW5 signals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--slow5",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read raw signals from one SLOW5 or BLOW5 file.\nValue: A matching local SLOW5 or BLOW5 file.\nIf omitted: For index, calling and event alignment, use the FAST5 path information instead.\nConditions: The .idx sibling is created by index unless skipped. Prepare it for read-only downstream staging.\nExample: Pass --slow5 signals.blow5.",
          "taffish:cli": {
            "origin": "local",
            "long": "--slow5"
          },
          "secondaryFiles": [
            {
              "pattern": ".idx",
              "required": false
            }
          ]
        },
        {
          "id": "region",
          "label": "Reference window or BED path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict processing to a chosen region.\nValue: A reference range such as contig:start-end, or a local .bed path to a list of regions.\nIf omitted: Process the input BAM without a region restriction.\nConditions: Use contigs present in both BAM and reference. A custom BED path must be visible in the container.\nExample: Pass -w tig00000118:1-1000.",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--window"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker count for this operation.\nValue: A positive integer number of threads.\nIf omitted: The built-in setting is 8 threads before a profile or other option overrides it.\nConditions: For index this sets BGZF compression threads. For signal analysis it sets processing threads.\nExample: Pass -t 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "batch",
          "label": "Reads per batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-K"
          },
          "doc": "Purpose: Bound the number of reads loaded in one batch.\nValue: A positive integer read count.\nIf omitted: The built-in limit is 512 reads per batch.\nConditions: The base-count limit also applies. A profile can change the starting values.\nExample: Pass -K 8.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K",
            "long": "--batchsize"
          }
        },
        {
          "id": "bases",
          "label": "Bases per batch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Bound the number of bases loaded per batch.\nValue: A positive base count, optionally scaled by decimal K, M or G.\nIf omitted: The built-in limit is 5 million bases.\nConditions: Both read-count and base-count limits apply. The native parser checks the scaled value.\nExample: Pass -B 100K.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B",
            "long": "--max-bases"
          }
        },
        {
          "id": "mapq",
          "label": "Minimum mapping quality",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--min-mapq"
          },
          "doc": "Purpose: Ignore alignments below this MAPQ.\nValue: An integer BAM mapping-quality threshold.\nIf omitted: The built-in cutoff is 20.\nConditions: Check the BAM's reported qualities. A cutoff of 0 retains alignments with MAPQ 0.\nExample: Pass --min-mapq 0.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-mapq"
          }
        },
        {
          "id": "secondary",
          "label": "Include secondary mappings",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "yes",
                "no",
                "y",
                "n"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--secondary"
          },
          "doc": "Purpose: Choose whether BAM secondary alignments are eligible.\nValue: Use yes or y to include them, or no or n to skip them.\nIf omitted: Secondary mappings are omitted.\nConditions: MAPQ and other read filters still apply.\nExample: Pass --secondary yes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--secondary"
          }
        },
        {
          "id": "io_workers",
          "label": "FAST5 I/O processes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--iop"
          },
          "doc": "Purpose: Set the number of processes that read FAST5 files.\nValue: A positive number of processes.\nIf omitted: One I/O process is used.\nConditions: This setting has no effect on SLOW5/BLOW5. For FAST5 index with more than one I/O process, summary hints are ignored.\nExample: Pass --iop 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--iop"
          }
        },
        {
          "id": "pore",
          "label": "Pore chemistry",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "r9",
                "r10",
                "rna004"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--pore"
          },
          "doc": "Purpose: Select the chemistry used for signal interpretation.\nValue: r9, r10 or rna004. Select the value for the existing dataset.\nIf omitted: R9 is the fallback. The SLOW5 reader can detect chemistry from its header.\nConditions: This CPU package supports the documented chemistries. RNA methylation calling is unavailable.\nExample: Pass --pore r9.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pore"
          }
        },
        {
          "id": "skip_unreadable",
          "label": "Unreadable FAST5 policy",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "yes",
                "no",
                "y",
                "n"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--skip-unreadable"
          },
          "doc": "Purpose: Choose whether to skip a read whose FAST5 signal cannot be read.\nValue: Use yes or y to skip, or no or n to terminate on an unreadable signal.\nIf omitted: The default is yes.\nConditions: This is a FAST5 reading option. Check diagnostics for skipped reads.\nExample: Pass --skip-unreadable yes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-unreadable"
          }
        },
        {
          "id": "min_events",
          "label": "Minimum recalibration events",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--min-recalib-events"
          },
          "doc": "Purpose: Control the minimum event count for per-read recalibration.\nValue: A positive integer number of events.\nIf omitted: The built-in minimum is 200 events.\nConditions: Reads that fail native calibration may produce no result rows.\nExample: Pass --min-recalib-events 200.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min-recalib-events"
          }
        },
        {
          "id": "nucleotide_model",
          "label": "Custom nucleotide model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 16,
            "prefix": "--kmer-model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative nucleotide k-mer model.\nValue: A compatible f5c tabular nucleotide model with k-mer size up to 9.\nIf omitted: A built-in model is chosen using pore and molecule type.\nConditions: Use a model with the required k-mer width and columns for the existing data.\nExample: Pass --kmer-model nucleotide.model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer-model"
          }
        },
        {
          "id": "long_read_bam",
          "label": "BAM of skipped long reads",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 17,
            "prefix": "--skip-ultra",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write alignments excluded by the long-read cutoff to this BAM.\nValue: A writable new or replaceable BAM filename.\nIf omitted: The program does not open a separate long-read BAM.\nConditions: Set --ultra-thresh if a different cutoff is required. This side product has no automatically promised BAI.\nExample: Pass --skip-ultra long-reads.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip-ultra"
          }
        },
        {
          "id": "long_threshold",
          "label": "Long-read cutoff",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--ultra-thresh"
          },
          "doc": "Purpose: Set the read-length threshold used by --skip-ultra.\nValue: An integer number of bases.\nIf omitted: The built-in threshold is 100000 bases.\nConditions: Choose the output BAM with --skip-ultra for this filter to have an output destination.\nExample: Pass --ultra-thresh 100000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ultra-thresh"
          }
        },
        {
          "id": "verbose",
          "label": "Verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-v"
          },
          "doc": "Purpose: Select a level of diagnostic detail.\nValue: An integer level.\nIf omitted: The analysis and resquiggle programs start at level 0.\nConditions: Information and progress appear on stderr.\nExample: Pass -v 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash keeps stdout.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o events.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "event_summary",
          "label": "Per-read summary path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 21,
            "prefix": "--summary",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a separate tab-delimited alignment summary.\nValue: A writable file path.\nIf omitted: No summary table is opened.\nConditions: The eventalign summary is distinct from the main events output.\nExample: Pass --summary summary.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--summary"
          }
        },
        {
          "id": "sam",
          "label": "SAM output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--sam"
          },
          "doc": "Purpose: Write event alignment records in SAM format.\nValue: Enable the switch without an argument.\nIf omitted: The standard event table is selected unless another format is requested.\nConditions: Use one primary output format at a time.\nExample: Enable --sam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sam",
            "short": "-a"
          }
        },
        {
          "id": "paf",
          "label": "PAF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--paf"
          },
          "doc": "Purpose: Write event-to-reference or signal-to-read mappings in PAF format.\nValue: Enable the switch without an argument.\nIf omitted: Use the native tabular output unless another format is selected.\nConditions: For eventalign choose one primary format. In resquiggle this selects signal-to-read PAF.\nExample: Enable --paf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paf",
            "short": "-c"
          }
        },
        {
          "id": "m6anet",
          "label": "m6Anet table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--m6anet"
          },
          "doc": "Purpose: Write the event summary layout used by m6Anet.\nValue: Enable the switch without an argument.\nIf omitted: Use the standard event table unless SAM or PAF is selected.\nConditions: Select one primary format. This f5c command writes a table.\nExample: Enable --m6anet.",
          "taffish:cli": {
            "origin": "local",
            "long": "--m6anet"
          }
        },
        {
          "id": "sam_version",
          "label": "Event SAM version",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--sam-out-version"
          },
          "doc": "Purpose: Select the layout of event SAM records.\nValue: Integer 1 for the older layout or 2 for the current layout.\nIf omitted: SAM output uses version 2.\nConditions: This setting affects SAM output.\nExample: Pass --sam-out-version 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sam-out-version"
          }
        },
        {
          "id": "read_names",
          "label": "Read identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--print-read-names"
          },
          "doc": "Purpose: Print per-read identifiers in the TSV.\nValue: Enable the switch without an argument.\nIf omitted: The default TSV uses read indexes.\nConditions: This changes the read column of tabular event output.\nExample: Enable --print-read-names.",
          "taffish:cli": {
            "origin": "local",
            "long": "--print-read-names"
          }
        },
        {
          "id": "scale_events",
          "label": "Scale events to model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--scale-events"
          },
          "doc": "Purpose: Express the observed events on the model's scale.\nValue: Enable the switch without an argument.\nIf omitted: Scale the model to the observed events.\nConditions: Interpret the event-level and model columns using the selected scale.\nExample: Enable --scale-events.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scale-events"
          }
        },
        {
          "id": "samples",
          "label": "Raw samples in TSV",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--samples"
          },
          "doc": "Purpose: Append raw signal samples to event TSV rows.\nValue: Enable the switch without an argument.\nIf omitted: The event TSV omits raw sample lists.\nConditions: This widens the standard TSV and can substantially increase output size.\nExample: Enable --samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples"
          }
        },
        {
          "id": "signal_index",
          "label": "Signal interval columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--signal-index"
          },
          "doc": "Purpose: Include raw signal start and end indexes in tabular event output.\nValue: Enable the switch without an argument.\nIf omitted: These columns are omitted.\nConditions: Use with the standard TSV or a compatible tabular mode.\nExample: Enable --signal-index.",
          "taffish:cli": {
            "origin": "local",
            "long": "--signal-index"
          }
        },
        {
          "id": "rna",
          "label": "Direct RNA signal",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--rna"
          },
          "doc": "Purpose: Indicate that the existing input is direct RNA.\nValue: Enable the switch without an argument.\nIf omitted: The native reader can infer direct RNA from a suitable SLOW5 header; otherwise it starts in DNA mode.\nConditions: Use in eventalign or resquiggle with compatible chemistry and data.\nExample: Enable --rna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rna"
          }
        },
        {
          "id": "collapse",
          "label": "Collapse stays",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--collapse-events"
          },
          "doc": "Purpose: Collapse events that remain aligned to the same reference k-mer.\nValue: Enable the switch without an argument.\nIf omitted: Keep the individual event records.\nConditions: The number of emitted tabular rows can change.\nExample: Enable --collapse-events.",
          "taffish:cli": {
            "origin": "local",
            "long": "--collapse-events"
          }
        },
        {
          "id": "read_kmer",
          "label": "Experimental read k-mer columns",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--read-kmer"
          },
          "doc": "Purpose: Append read_pos and read_kmer to the standard event TSV. The first value is a zero-based read offset. Each character of the k-mer corresponds to a reference position in the alignment.\nValue: Enable the switch without an argument.\nIf omitted: The standard event table ends after its usual event, signal or sample columns.\nConditions: A period marks a reference base without a mapped read base. On the packaged reverse-strand read, f5c indexes the supplied basecall sequence in its original order. SAM, PAF and m6Anet keep their usual layout. Enabling this option emits an experimental warning on stderr.\nExample: Enable --read-kmer.",
          "taffish:cli": {
            "origin": "local",
            "long": "--read-kmer"
          }
        },
        {
          "id": "help",
          "label": "Read eventalign help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: The selected event format is written to stdout unless a named output is requested. Standard TSV includes reference position, k-mer, event and model measurements. The experimental --read-kmer switch appends read_pos and read_kmer to that table.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.sam",
              "*.paf",
              "*.bam"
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
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: The selected event format is written to stdout unless a named output is requested. Standard TSV includes reference position, k-mer, event and model measurements. The experimental --read-kmer switch appends read_pos and read_kmer to that table."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Developer diagnostics are available manually via --print-events, --print-banded-aln, --print-scaling, --print-raw, --debug-break, --profile-cpu, --write-dump and --read-dump. Raw FAST5 dumps use a fixed working-directory filename. CPU packaging supplies no GPU execution."
        ],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout"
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
                "input": "profile"
              },
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "sam"
              },
              {
                "input": "paf"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              },
              {
                "input": "read_kmer"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "batch-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "batch"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batch"
              }
            }
          },
          {
            "key": "io_workers-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "io_workers"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "io_workers"
              }
            }
          },
          {
            "key": "min_events-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "min_events"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "min_events"
              }
            }
          },
          {
            "key": "sam_version-domain",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "sam_version"
                  },
                  "value": 1
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "sam_version"
                  },
                  "value": 2
                }
              ]
            },
            "doc": "Only output versions 1 and 2 are accepted.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "sam_version"
              }
            }
          },
          {
            "key": "sam-excludes-paf",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "paf"
                }
              }
            },
            "doc": "Choose at most one primary event output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "sam"
              }
            }
          },
          {
            "key": "sam-excludes-m6anet",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "m6anet"
                }
              }
            },
            "doc": "Choose at most one primary event output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "sam"
              }
            }
          },
          {
            "key": "paf-excludes-m6anet",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "m6anet"
                }
              }
            },
            "doc": "Choose at most one primary event output format.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "paf"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read eventalign help",
            "doc": "List options for this subcommand. Read usage on stdout.",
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
                "doc": "List options for this subcommand. Read usage on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "help-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "version-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "slow5",
            "label": "Use SLOW5 or BLOW5",
            "doc": "Align raw-signal events to reference k-mers. Select ordinary event TSV, SAM, PAF, or m6Anet tabular output. Supply the signal file matching the basecalls.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "sam"
              },
              {
                "input": "paf"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              },
              {
                "input": "read_kmer"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Align raw-signal events to reference k-mers. Select ordinary event TSV, SAM, PAF, or m6Anet tabular output. Supply the signal file matching the basecalls.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  }
                ]
              },
              {
                "key": "observed",
                "doc": "Select the packaged read and use one CPU worker.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  }
                ]
              },
              {
                "key": "identifiers",
                "doc": "Return read names, signal indices and a separate summary file.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "read_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "signal_index"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "event_summary"
                    },
                    "value": "summary.tsv"
                  }
                ]
              },
              {
                "key": "read-kmers",
                "doc": "Open reads-events.tsv and inspect its final columns, read_pos and read_kmer, for each event.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "read_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_kmer"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "reads-events.tsv"
                  }
                ]
              },
              {
                "key": "collapsed-read-kmers",
                "doc": "Keep the two experimental read columns after the signal intervals when collapsing repeated reference positions.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "read_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "signal_index"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "collapse"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_kmer"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the standard events to a named TSV.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "events.tsv"
                  }
                ]
              },
              {
                "key": "scaled",
                "doc": "Report collapsed events with signal intervals and samples, using the observed read identifier.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "y"
                  },
                  {
                    "ref": {
                      "input": "scale_events"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "collapse"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "signal_index"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "window",
                "doc": "Use an R9 model for the named range with explicit profile overrides.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "profile"
                    },
                    "value": "laptop"
                  },
                  {
                    "ref": {
                      "input": "pore"
                    },
                    "value": "r9"
                  },
                  {
                    "ref": {
                      "input": "nucleotide_model"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.model"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "tig00000118:1-1000"
                  },
                  {
                    "ref": {
                      "input": "min_events"
                    },
                    "value": 200
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "long-reads",
                "doc": "Write long-read alignments exceeding the cutoff to a separate BAM.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "long_read_bam"
                    },
                    "value": "long-reads.bam"
                  },
                  {
                    "ref": {
                      "input": "long_threshold"
                    },
                    "value": 100000
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-slow5",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "signals"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paf"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "m6anet"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "fast5",
            "label": "Use indexed FAST5 signals",
            "doc": "Use the .index.readdb beside the reads. Its FAST5 paths must be reachable inside the container at execution time.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "sam"
              },
              {
                "input": "paf"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              },
              {
                "input": "read_kmer"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the .index.readdb beside the reads. Its FAST5 paths must be reachable inside the container at execution time.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  }
                ]
              },
              {
                "key": "observed",
                "doc": "Read the packaged FAST5 through its map.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "io_workers"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_unreadable"
                    },
                    "value": "yes"
                  }
                ]
              },
              {
                "key": "read-kmers",
                "doc": "Read the experimental columns for FAST5 events from stdout.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "read_names"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "read_kmer"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fast5",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "signals"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "sam"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paf"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "m6anet"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "sam",
            "label": "Select sam output",
            "doc": "Write SAM records, including an alignment header. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "sam"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "paf"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "sam"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write SAM records, including an alignment header. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Write the older SAM layout to a local file.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "sam"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sam_version"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "events.sam"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sam",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "sam"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "paf",
            "label": "Select paf output",
            "doc": "Write event PAF alignments with signal-related tags. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "paf"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "sam"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write event PAF alignments with signal-related tags. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paf",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "m6anet",
            "label": "Select m6anet output",
            "doc": "Write an m6Anet-compatible event summary table. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "m6anet"
              },
              {
                "input": "profile"
              },
              {
                "input": "region"
              },
              {
                "input": "io_workers"
              },
              {
                "input": "pore"
              },
              {
                "input": "skip_unreadable"
              },
              {
                "input": "min_events"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "long_read_bam"
              },
              {
                "input": "long_threshold"
              },
              {
                "input": "verbose"
              },
              {
                "input": "destination"
              },
              {
                "input": "event_summary"
              },
              {
                "input": "sam"
              },
              {
                "input": "paf"
              },
              {
                "input": "sam_version"
              },
              {
                "input": "read_names"
              },
              {
                "input": "scale_events"
              },
              {
                "input": "samples"
              },
              {
                "input": "signal_index"
              },
              {
                "input": "rna"
              },
              {
                "input": "collapse"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "alignments"
              },
              {
                "input": "reference"
              },
              {
                "input": "signals"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "mapq"
              },
              {
                "input": "secondary"
              },
              {
                "input": "m6anet"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write an m6Anet-compatible event summary table. The example uses BLOW5. An indexed FAST5 tree also supplies signal.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.sorted.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  },
                  {
                    "ref": {
                      "input": "mapq"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "secondary"
                    },
                    "value": "yes"
                  },
                  {
                    "ref": {
                      "input": "m6anet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-m6anet",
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
                        "input": "alignments"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "m6anet"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "skipped-bam",
              "summary"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected event format is written to stdout unless a named output is requested. Standard TSV includes reference position, k-mer, event and model measurements. The experimental --read-kmer switch appends read_pos and read_kmer to that table.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "destination"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "Open the path given to -o for the primary output. Omit it or pass a dash to read stdout.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "skipped-bam",
            "label": "Skipped long-read BAM",
            "doc": "When --skip-ultra is set, the named BAM receives alignments excluded by the length criterion.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "long_read_bam"
              }
            }
          },
          {
            "key": "summary",
            "label": "Per-read summary table",
            "doc": "The path given to --summary contains a header and per-read alignment statistics, separate from the primary stream.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/meth_main.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/release-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "event_summary"
              }
            }
          },
          {
            "key": "help-stdout",
            "label": "Command help",
            "doc": "The usage and options for f5c eventalign are printed on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-help/stdout"
            ]
          },
          {
            "key": "version-stdout",
            "label": "Native version",
            "doc": "The native program prints F5C 1.7 on stdout and exits without analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/eventalign/long-version/stdout"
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
      "id": "#meth-freq",
      "class": "CommandLineTool",
      "label": "Aggregate per-read call files",
      "doc": "Summarize per-read call TSV at genomic sites or groups. The default cutoff is 2.5 in absolute log-likelihood ratio. The output reports called sites, methylated sites, their ratio to three decimal places, and the group sequence.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "meth-freq"
      ],
      "inputs": [
        {
          "id": "calls",
          "label": "Per-read call table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a tab-separated f5c call table from a file.\nValue: The exact v1 or v2 header with num_motifs or num_cpgs followed by per-read rows.\nIf omitted: The native command reads stdin.\nConditions: Use the stdin form for a pipe. A literal dash passed to -i is a real filename.\nExample: Pass -i calls.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--input"
          }
        },
        {
          "id": "cutoff",
          "label": "Call threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-c"
          },
          "doc": "Purpose: Filter rows whose absolute log-likelihood ratio is below the threshold.\nValue: A numeric log-likelihood ratio cutoff.\nIf omitted: The native cutoff is 2.5.\nConditions: Rows equal to the threshold pass. Positive retained ratios count as methylated and counts contribute to the denominator.\nExample: Pass -c 2.5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c",
            "long": "--call-threshold"
          }
        },
        {
          "id": "split",
          "label": "Split grouped CpGs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-s"
          },
          "doc": "Purpose: Emit one position per CG within a group of multiple sites.\nValue: Enable the switch without an argument.\nIf omitted: Keep one row keyed by chromosome, group start and end.\nConditions: The first CG anchors the start coordinate. Split rows carry split-group in the sequence column.\nExample: Enable -s.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--split-groups"
          }
        },
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash keeps stdout.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o freq.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "help",
          "label": "Read meth-freq help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Read the frequency table on stdout when -o is omitted or is a single dash.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Without -i the native reader consumes a tab-delimited per-read calls stream with its exact header."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Read the frequency table on stdout when -o is omitted or is a single dash."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout"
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
                "input": "calls"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "split"
              },
              {
                "input": "destination"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read meth-freq help",
            "doc": "List options for this subcommand. Read usage on stdout.",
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
                "doc": "List options for this subcommand. Read usage on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "help-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "version-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "aggregate",
            "label": "Calculate group frequencies",
            "doc": "A retained row contributes its motif count. Sum called and methylated counts over records at the same group.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "calls"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "split"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "calls"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "A retained row contributes its motif count. Sum called and methylated counts over records at the same group.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  }
                ]
              },
              {
                "key": "split",
                "doc": "Split multi-CG groups into individual positions using their CG offsets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cutoff"
                    },
                    "value": 2.5
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the frequency table to a named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "calls"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "freq.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-aggregate",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "calls"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the frequency table on stdout when -o is omitted or is a single dash.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "destination"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "Read the frequency TSV at -o. A dash keeps it on stdout.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "help-stdout",
            "label": "Command help",
            "doc": "The usage and options for f5c meth-freq are printed on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout"
            ]
          },
          {
            "key": "version-stdout",
            "label": "Native version",
            "doc": "The native program prints F5C 1.7 on stdout and exits without analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-version/stdout"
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
      "id": "#meth-freq-stdin",
      "class": "CommandLineTool",
      "label": "Aggregate calls from stdin",
      "doc": "Summarize per-read call TSV at genomic sites or groups. The default cutoff is 2.5 in absolute log-likelihood ratio. The output reports called sites, methylated sites, their ratio to three decimal places, and the group sequence.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "meth-freq"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "File supplying CWL stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Redirect this file to the native standard input.\nValue: A complete per-read call TSV in one of f5c 1.7's four supported header layouts.\nIf omitted: The CWL stdin adapter requires a local file. The native pipeline can supply the stream directly.\nConditions: This file supplies standard input without a CLI flag.\nExample: Pass calls.tsv as a positional path."
        },
        {
          "id": "cutoff",
          "label": "Call threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-c"
          },
          "doc": "Purpose: Filter rows whose absolute log-likelihood ratio is below the threshold.\nValue: A numeric log-likelihood ratio cutoff.\nIf omitted: The native cutoff is 2.5.\nConditions: Rows equal to the threshold pass. Positive retained ratios count as methylated and counts contribute to the denominator.\nExample: Pass -c 2.5.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c",
            "long": "--call-threshold"
          }
        },
        {
          "id": "split",
          "label": "Split grouped CpGs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-s"
          },
          "doc": "Purpose: Emit one position per CG within a group of multiple sites.\nValue: Enable the switch without an argument.\nIf omitted: Keep one row keyed by chromosome, group start and end.\nConditions: The first CG anchors the start coordinate. Split rows carry split-group in the sequence column.\nExample: Enable -s.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--split-groups"
          }
        },
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash keeps stdout.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o freq.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the frequency table on stdout when -o is omitted or is a single dash.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Without -i the native reader consumes a tab-delimited per-read calls stream with its exact header."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the frequency table on stdout when -o is omitted or is a single dash."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout"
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
                "input": "cutoff"
              },
              {
                "input": "split"
              },
              {
                "input": "destination"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "aggregate",
            "label": "Calculate group frequencies",
            "doc": "A retained row contributes its motif count. Sum called and methylated counts over records at the same group.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply a finite call table through the native pipe or the CWL stdin adapter."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "cutoff"
              },
              {
                "input": "split"
              },
              {
                "input": "destination"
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
                "doc": "A retained row contributes its motif count. Sum called and methylated counts over records at the same group.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "calls.tsv provides a header and per-read call records."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  }
                ]
              },
              {
                "key": "split",
                "doc": "Split multi-CG groups into individual positions using their CG offsets.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "calls.tsv provides a header and per-read call records."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "split"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cutoff"
                    },
                    "value": 2.5
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the frequency table to a named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "calls.tsv provides a header and per-read call records."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "calls.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "freq.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-aggregate",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stream_source"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the frequency table on stdout when -o is omitted or is a single dash.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "destination"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "Read the frequency TSV at -o. A dash keeps it on stdout.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/meth-freq/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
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
      "id": "#freq-merge",
      "class": "CommandLineTool",
      "label": "Merge frequency tables",
      "doc": "Merge at least two f5c frequency tables sorted by chromosome in lexical order and then start coordinate. At a shared chromosome and start the program sums called and methylated counts and recalculates their ratio. Use consistent group metadata at shared sites.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "freq-merge"
      ],
      "inputs": [
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash names a real file.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o merged.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "tables",
          "label": "Frequency tables",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Merge a set of sorted f5c frequency tables.\nValue: Two or more tab-separated meth-freq output files as separate positional paths, in the chosen order.\nIf omitted: Fewer than two files produce usage and a nonzero exit.\nConditions: Use the same definition of groups and compatible metadata at a shared chromosome and start. The output header follows the last input's recognized header.\nExample: Pass a.tsv and b.tsv as separate words."
        },
        {
          "id": "help",
          "label": "Read freq-merge help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: The merged frequency table goes to stdout when -o is omitted. A named output receives the file instead.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "-"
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
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: The merged frequency table goes to stdout when -o is omitted. A named output receives the file instead."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout"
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
                "input": "destination"
              },
              {
                "input": "tables"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "help",
            "label": "Read freq-merge help",
            "doc": "List options for this subcommand. Read usage on stdout.",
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
                "doc": "List options for this subcommand. Read usage on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "help-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "version-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "merge",
            "label": "Merge two or more sorted tables",
            "doc": "Two input rows with counts 1 of 2 and 2 of 3 at one site produce 3 of 5 (0.600).",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tables"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "tables"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Two input rows with counts 1 of 2 and 2 of 3 at one site produce 3 of 5 (0.600).",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.tsv"
                      },
                      {
                        "class": "File",
                        "location": "b.tsv"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the merged rows to a file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.tsv"
                      },
                      {
                        "class": "File",
                        "location": "b.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "merged.tsv"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merge",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "tables"
                  },
                  "min": 2
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The merged frequency table goes to stdout when -o is omitted. A named output receives the file instead.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "destination"
                }
              }
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "The named output receives the merged frequency table. In this subcommand -o - creates a file literally named -.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/freq_merge.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                }
              ]
            }
          },
          {
            "key": "help-stdout",
            "label": "Command help",
            "doc": "The usage and options for f5c freq-merge are printed on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-help/stdout"
            ]
          },
          {
            "key": "version-stdout",
            "label": "Native version",
            "doc": "The native program prints F5C 1.7 on stdout and exits without analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/freq-merge/long-version/stdout"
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
      "id": "#resquiggle",
      "class": "CommandLineTool",
      "label": "Align raw signals to basecalled reads",
      "doc": "Use basecalled FASTA/FASTQ and SLOW5/BLOW5 with matching read IDs. This command reads sequences sequentially and directly loads the signal index. It needs no reference, BAM or sequence .index. If the signal index is missing the native loader can create it beside a writable signal file.",
      "baseCommand": [
        "taf-f5c",
        "f5c",
        "resquiggle"
      ],
      "inputs": [
        {
          "id": "profile",
          "label": "Processing profile",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load a named set of batch and worker settings.\nValue: A packaged preset such as laptop, desktop or hpc, or a path to a seven-number local profile file.\nIf omitted: Use the built-in settings.\nConditions: The parser applies a profile when it encounters -x. This form emits it before separate worker and batch overrides.\nExample: Pass -x laptop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--profile"
          }
        },
        {
          "id": "threads",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker count for this operation.\nValue: A positive integer number of threads.\nIf omitted: The built-in setting is 8 threads before a profile or other option overrides it.\nConditions: For index this sets BGZF compression threads. For signal analysis it sets processing threads.\nExample: Pass -t 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "batch",
          "label": "Reads per batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-K"
          },
          "doc": "Purpose: Bound the number of reads loaded in one batch.\nValue: A positive integer read count.\nIf omitted: The built-in limit is 512 reads per batch.\nConditions: The base-count limit also applies. A profile can change the starting values.\nExample: Pass -K 8.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K",
            "long": "--batchsize"
          }
        },
        {
          "id": "bases",
          "label": "Bases per batch",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Bound the number of bases loaded per batch.\nValue: A positive base count, optionally scaled by decimal K, M or G.\nIf omitted: The built-in limit is 5 million bases.\nConditions: Both read-count and base-count limits apply. The native parser checks the scaled value.\nExample: Pass -B 100K.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B",
            "long": "--max-bases"
          }
        },
        {
          "id": "verbose",
          "label": "Verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-v"
          },
          "doc": "Purpose: Select a level of diagnostic detail.\nValue: An integer level.\nIf omitted: The analysis and resquiggle programs start at level 0.\nConditions: Information and progress appear on stderr.\nExample: Pass -v 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v",
            "long": "--verbose"
          }
        },
        {
          "id": "nucleotide_model",
          "label": "Custom nucleotide model",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--kmer-model",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load an alternative nucleotide k-mer model.\nValue: A compatible f5c tabular nucleotide model with k-mer size up to 9.\nIf omitted: A built-in model is chosen using pore and molecule type.\nConditions: Use a model with the required k-mer width and columns for the existing data.\nExample: Pass --kmer-model nucleotide.model.",
          "taffish:cli": {
            "origin": "local",
            "long": "--kmer-model"
          }
        },
        {
          "id": "rna",
          "label": "Direct RNA signal",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--rna"
          },
          "doc": "Purpose: Indicate that the existing input is direct RNA.\nValue: Enable the switch without an argument.\nIf omitted: The native reader can infer direct RNA from a suitable SLOW5 header; otherwise it starts in DNA mode.\nConditions: Use in eventalign or resquiggle with compatible chemistry and data.\nExample: Enable --rna.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rna"
          }
        },
        {
          "id": "pore",
          "label": "Pore chemistry",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "r9",
                "r10",
                "rna004"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--pore"
          },
          "doc": "Purpose: Select the chemistry used for signal interpretation.\nValue: r9, r10 or rna004. Select the value for the existing dataset.\nIf omitted: R9 is the fallback. The SLOW5 reader can detect chemistry from its header.\nConditions: This CPU package supports the documented chemistries. RNA methylation calling is unavailable.\nExample: Pass --pore r9.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pore"
          }
        },
        {
          "id": "paf",
          "label": "PAF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--paf"
          },
          "doc": "Purpose: Write event-to-reference or signal-to-read mappings in PAF format.\nValue: Enable the switch without an argument.\nIf omitted: Use the native tabular output unless another format is selected.\nConditions: For eventalign choose one primary format. In resquiggle this selects signal-to-read PAF.\nExample: Enable --paf.",
          "taffish:cli": {
            "origin": "local",
            "long": "--paf",
            "short": "-c"
          }
        },
        {
          "id": "destination",
          "label": "Output path",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the primary output to this path.\nValue: A writable filename. An existing destination is truncated. A single dash keeps stdout.\nIf omitted: The primary output goes to stdout.\nConditions: Use a destination distinct from every input and index.\nExample: Pass -o resquiggle.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output"
          }
        },
        {
          "id": "reads",
          "label": "Basecalled reads",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Stream basecalled reads in input order.\nValue: A FASTA or FASTQ file. The native sequential reader also accepts gzip input.\nIf omitted: The first positional path is required.\nConditions: For resquiggle the reads do not need a prebuilt f5c sequence index.\nExample: Pass reads.fasta as a positional path."
        },
        {
          "id": "signals",
          "label": "SLOW5 or BLOW5 signals",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 101,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Look up raw signals for the basecalled read IDs.\nValue: The second positional file is local SLOW5/BLOW5, with a matching .idx if available.\nIf omitted: The second positional path is required.\nConditions: The signal reader can create .idx beside a writable input. Supply the existing sibling for read-only staging.\nExample: Pass signals.blow5 as a positional path.",
          "secondaryFiles": [
            {
              "pattern": ".idx",
              "required": false
            }
          ]
        },
        {
          "id": "help",
          "label": "Read resquiggle help",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--help"
          },
          "doc": "Purpose: List options for this subcommand.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--help",
            "short": "-h"
          }
        },
        {
          "id": "version",
          "label": "Read the upstream version",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": -50,
            "prefix": "--version"
          },
          "doc": "Purpose: Identify the underlying f5c program.\nValue: A switch taking no value.\nIf omitted: The command does not request this report.\nConditions: Use this switch alone. No data files are required.\nExample: Enable --version.",
          "taffish:cli": {
            "origin": "local",
            "long": "--version",
            "short": "-V"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Default TSV reports read ID, k-mer index and raw start/end offsets. PAF returns one alignment record per reported read.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "named_results",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Data files in the job directory",
          "doc": "Names matching the listed patterns in the top-level CWL job directory. Inspect the native destination directly for other paths.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*.paf"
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
          "doc": "With --help or --version, stdout contains the query response instead of analysis data. Otherwise: Default TSV reports read ID, k-mer index and raw start/end offsets. PAF returns one alignment record per reported read."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Paths outside the job directory and filenames outside the listed glob patterns require separate retrieval."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout"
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
                "input": "profile"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "verbose"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "rna"
              },
              {
                "input": "pore"
              },
              {
                "input": "paf"
              },
              {
                "input": "destination"
              },
              {
                "input": "reads"
              },
              {
                "input": "signals"
              },
              {
                "input": "help"
              },
              {
                "input": "version"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "threads-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "threads"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "batch-positive",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "batch"
              },
              "value": 0
            },
            "doc": "The native parser requires a positive integer for this setting.",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "batch"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "help",
            "label": "Read resquiggle help",
            "doc": "List options for this subcommand. Read usage on stdout.",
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
                "doc": "List options for this subcommand. Read usage on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "help"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "version"
                    }
                  }
                },
                "doc": "For this usage, select --help alone; omit --version. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "help-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "version",
            "label": "Read the upstream version",
            "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                "doc": "Identify the underlying f5c program. Read F5C 1.7 on stdout.",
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
                  "op": "eq",
                  "ref": {
                    "input": "version"
                  },
                  "value": true
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              },
              {
                "key": "single-query-report",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "help"
                    }
                  }
                },
                "doc": "For this usage, select --version alone; omit --help. To request another report, select its corresponding usage.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "version-stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "tsv",
            "label": "Report signal intervals",
            "doc": "Provide two positional files. The TSV reports zero-based raw-signal start and exclusive end.",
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
                "input": "signals"
              },
              {
                "input": "profile"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "verbose"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "rna"
              },
              {
                "input": "pore"
              },
              {
                "input": "paf"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "signals"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide two positional files. The TSV reports zero-based raw-signal start and exclusive end.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write signal intervals to a named table.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "resquiggle.tsv"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "batch"
                    },
                    "value": 8
                  },
                  {
                    "ref": {
                      "input": "bases"
                    },
                    "value": "100K"
                  }
                ]
              },
              {
                "key": "model",
                "doc": "Use the local R9 nucleotide model with single-worker override.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "profile"
                    },
                    "value": "laptop"
                  },
                  {
                    "ref": {
                      "input": "pore"
                    },
                    "value": "r9"
                  },
                  {
                    "ref": {
                      "input": "nucleotide_model"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotide.model"
                    }
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tsv",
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
                        "input": "signals"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "paf"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "signal-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "paf",
            "label": "Write signal-to-read PAF",
            "doc": "Use -c or --paf with the same ordered inputs.",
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
                "input": "signals"
              },
              {
                "input": "paf"
              },
              {
                "input": "profile"
              },
              {
                "input": "threads"
              },
              {
                "input": "batch"
              },
              {
                "input": "bases"
              },
              {
                "input": "verbose"
              },
              {
                "input": "nucleotide_model"
              },
              {
                "input": "rna"
              },
              {
                "input": "pore"
              },
              {
                "input": "destination"
              }
            ],
            "common": [
              {
                "input": "reads"
              },
              {
                "input": "signals"
              },
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use -c or --paf with the same ordered inputs.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write a PAF file for the packaged read.",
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
                      "location": "reads.fasta"
                    }
                  },
                  {
                    "ref": {
                      "input": "signals"
                    },
                    "value": {
                      "class": "File",
                      "location": "signals.blow5"
                    }
                  },
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "destination"
                    },
                    "value": "signal.paf"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-paf",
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
                        "input": "signals"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
                  "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "primary-file",
              "signal-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default TSV reports read ID, k-mer index and raw start/end offsets. PAF returns one alignment record per reported read.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "destination"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read status, progress, warnings and errors on stderr. A nonzero exit signals a failure. Inspect the data output separately.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "primary-file",
            "label": "Primary named output",
            "doc": "Inspect -o or the captured stdout for tabular or PAF signal-to-read coordinates.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "destination"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": ""
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "destination"
                  },
                  "value": "-"
                }
              ]
            }
          },
          {
            "key": "signal-index",
            "label": "Signal index side effect",
            "doc": "If missing, the native SLOW5 loader may write a .idx beside a writable signal file.",
            "kind": "side-effect",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/source/upstream/src/resquiggle.c",
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "help-stdout",
            "label": "Command help",
            "doc": "The usage and options for f5c resquiggle are printed on stdout. No analysis result is produced.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-help/stdout"
            ]
          },
          {
            "key": "version-stdout",
            "label": "Native version",
            "doc": "The native program prints F5C 1.7 on stdout and exits without analysis.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/f5c/1.7-r1/rev-1/intake-01/queries/resquiggle/long-version/stdout"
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
