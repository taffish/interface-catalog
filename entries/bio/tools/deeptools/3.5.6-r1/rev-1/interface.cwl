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
  "taffish:entryBasis": "The tagged launcher help and installed deepTools metadata agree on 22 native commands. The scope of each described form is given below. The default command lists tools. Four command groups expose 15 subcommands. The forms cover all these release-owned entry points. The bounded filterValues invocation reproduces an upstream failure. Individual forms list optional parameters outside their scope.",
  "taffish:app": {
    "repository": "https://github.com/taffish/deeptools",
    "name": "deeptools",
    "version": "3.5.6-r1",
    "command": "taf-deeptools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a deepTools task",
      "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes.",
      "baseCommand": [
        "taf-deeptools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-preview",
            "#native-help",
            "#native-version",
            "#bam-summaries",
            "#bw-summaries",
            "#make-matrix",
            "#matrix-operations",
            "#bam-coverage",
            "#bam-compare",
            "#bigwig-compare",
            "#bigwig-average",
            "#sieve-bam",
            "#sieve-bed",
            "#estimate-filtering",
            "#estimate-filtering-file",
            "#fragment-lengths",
            "#coverage-threshold",
            "#coverage-threshold-bed",
            "#matrix-heatmap",
            "#matrix-profile",
            "#correlation",
            "#pca",
            "#fingerprint",
            "#enrichment",
            "#scale-factors",
            "#gc-frequencies",
            "#gc-correction"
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
            "label": "Choose a deepTools task",
            "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes.",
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
                "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the package manual. Start with indexed BAMs to filter or summarize alignments. Use signal tracks and regions to generate a computeMatrix matrix for plots or manipulation. A multi-sample summary NPZ feeds sample correlation and PCA. Choose a command group below to see its distinct input modes.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "label": "Identify the TAFFISH package",
      "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher.",
      "baseCommand": [
        "taf-deeptools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/version/stdout"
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
            "label": "Identify the TAFFISH package",
            "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher.",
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
                "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the full packaging version 3.5.6-r1 and package identity from the tagged launcher.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "label": "Preview the default wrapper command",
      "doc": "Read the shell generated for the default command. The native application is not run.",
      "baseCommand": [
        "taf-deeptools",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the shell generated for the default command. The native application is not run.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read the shell generated for the default command. The native application is not run."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/compile/stdout"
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
            "label": "Preview the default wrapper command",
            "doc": "Read the shell generated for the default command. The native application is not run.",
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
                "doc": "Read the shell generated for the default command. The native application is not run.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/compile/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the shell generated for the default command. The native application is not run.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/compile/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/host-02/compile/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read the native deepTools command list",
      "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher.",
      "baseCommand": [
        "taf-deeptools",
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
          "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-help/stdout"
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
            "label": "Read the native deepTools command list",
            "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher.",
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
                "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the command list printed by deepTools itself. The delimiter passes the option through the TAFFISH launcher.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "label": "Read the native deepTools version",
      "doc": "Read the upstream program version 3.5.6 from the installed distribution.",
      "baseCommand": [
        "taf-deeptools",
        "--",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the upstream program version 3.5.6 from the installed distribution.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read the upstream program version 3.5.6 from the installed distribution."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-version/stdout"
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
            "label": "Read the native deepTools version",
            "doc": "Read the upstream program version 3.5.6 from the installed distribution.",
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
                "doc": "Read the upstream program version 3.5.6 from the installed distribution.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the upstream program version 3.5.6 from the installed distribution.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/deeptools-version/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#bam-summaries",
      "class": "CommandLineTool",
      "label": "Choose a BAM summary",
      "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample.",
      "baseCommand": [
        "taf-deeptools",
        "multiBamSummary",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#bam-summary-bins",
            "#bam-summary-regions"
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
            "label": "Choose a BAM summary",
            "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample.",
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
                "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Choose whole-reference bins or named BED intervals to calculate alignment counts per sample.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#bw-summaries",
      "class": "CommandLineTool",
      "label": "Choose a bigWig summary",
      "doc": "Choose bins or named intervals to calculate average track signal for each sample.",
      "baseCommand": [
        "taf-deeptools",
        "multiBigwigSummary",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Choose bins or named intervals to calculate average track signal for each sample.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Choose bins or named intervals to calculate average track signal for each sample."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#bw-summary-bins",
            "#bw-summary-regions"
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
            "label": "Choose a bigWig summary",
            "doc": "Choose bins or named intervals to calculate average track signal for each sample.",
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
                "doc": "Choose bins or named intervals to calculate average track signal for each sample.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Choose bins or named intervals to calculate average track signal for each sample.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#make-matrix",
      "class": "CommandLineTool",
      "label": "Choose a signal matrix layout",
      "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrix",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#matrix-scale-regions",
            "#matrix-reference-point"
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
            "label": "Choose a signal matrix layout",
            "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows.",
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
                "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Choose scaled region bodies for relative positions or a reference point for flanking windows.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#matrix-operations",
      "class": "CommandLineTool",
      "label": "Choose a matrix operation",
      "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check captured stderr for launcher or compiler errors.",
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
          "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr for launcher or compiler errors."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The released launcher or native program produced the query text recorded here."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations-help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#matrix-op-info",
            "#matrix-op-relabel",
            "#matrix-op-subset",
            "#matrix-op-filterstrand",
            "#matrix-op-filtervalues",
            "#matrix-op-rbind",
            "#matrix-op-cbind",
            "#matrix-op-sort",
            "#matrix-op-datarange"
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
            "label": "Choose a matrix operation",
            "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices.",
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
                "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices.",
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read labels and score ranges, select rows or samples, relabel, sort, or combine existing matrices.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr for launcher or compiler errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/docs/help.md"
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
      "id": "#bam-coverage",
      "class": "CommandLineTool",
      "label": "Calculate coverage from a BAM",
      "doc": "Count reads overlapping each genomic bin in one aligned sample. Choose binary bigWig or textual bedGraph output.",
      "baseCommand": [
        "taf-deeptools",
        "bamCoverage"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Output signal",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the coverage from the named bigWig or the fourth column of the bedGraph. Summing per-base depth gives 400 for the first small release BAM.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sample1.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "format",
          "label": "Track format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bigwig",
                "bedgraph"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--outFileFormat"
          },
          "doc": "Purpose: Choose how to store the result.\nValue: bigwig yields a binary indexed track. bedgraph yields four text columns.\nIf omitted: Write bigwig.\nConditions: Choose a matching output filename extension to make retrieval clear.\nExample: Use bedgraph for coverage.bedgraph.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileFormat",
            "short": "-of"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 50 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "normalization",
          "label": "Coverage normalization",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "RPKM",
                "CPM",
                "BPM",
                "RPGC",
                "None"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--normalizeUsing"
          },
          "doc": "Purpose: Select the units of the output signal.\nValue: CPM scales per million mapped reads. RPKM also accounts for bin width in kilobases. BPM scales by the total across bins. RPGC scales to onefold genomic coverage. None leaves the counts unnormalized.\nIf omitted: Leave coverage unnormalized.\nConditions: RPGC needs the effective mappable genome size. Compare tracks calculated using compatible definitions.\nExample: Use CPM for counts per million mapped reads.",
          "taffish:cli": {
            "origin": "local",
            "long": "--normalizeUsing"
          }
        },
        {
          "id": "effective_size",
          "label": "Effective genome size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--effectiveGenomeSize"
          },
          "doc": "Purpose: Supply the mappable genome size used for RPGC normalization.\nValue: A positive number of reference bases.\nIf omitted: RPGC exits with an error if the size is omitted.\nConditions: Use the size consistent with this alignment and its excluded regions.\nExample: Use 1000 for the artificial chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--effectiveGenomeSize"
          }
        },
        {
          "id": "multiplier",
          "label": "Additional multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--scaleFactor"
          },
          "doc": "Purpose: Multiply the signal by this factor after any requested normalization.\nValue: A numeric scalar.\nIf omitted: Use 1.\nConditions: On unnormalized data this directly scales the read counts.\nExample: Use 2 with CPM on the eight mapped records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaleFactor"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The numeric signal is stored at the chosen destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Output signal",
          "doc": "Read the coverage from the named bigWig or the fourth column of the bedGraph. Summing per-base depth gives 400 for the first small release BAM.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The numeric signal is stored at the chosen destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --MNase, --Offset, --blackListFileName/-bl, --centerReads, --exactScaling, --extendReads/-e, --filterRNAstrand, --help/-h, --ignoreDuplicates, --ignoreForNormalization/-ignore, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --region/-r, --samFlagExclude, --samFlagInclude, --skipNonCoveredRegions/--skipNAs, --smoothLength, --verbose/-v, --version"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "format"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "normalization"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "multiplier"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "rpgc-size",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "effective_size"
                  }
                },
                {
                  "op": "gt",
                  "ref": {
                    "input": "effective_size"
                  },
                  "value": 0
                }
              ]
            },
            "doc": "Supply a positive mappable genome size for RPGC.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "normalization"
              },
              "value": "RPGC"
            }
          }
        ],
        "scenarios": [
          {
            "key": "signal",
            "label": "Calculate coverage from a BAM",
            "doc": "Count reads overlapping each genomic bin in one aligned sample. Choose binary bigWig or textual bedGraph output. Read the coverage from the named bigWig or the fourth column of the bedGraph. Summing per-base depth gives 400 for the first small release BAM.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "normalization"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "multiplier"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Count reads overlapping each genomic bin in one aligned sample. Choose binary bigWig or textual bedGraph output. Read the coverage from the named bigWig or the fourth column of the bedGraph. Summing per-base depth gives 400 for the first small release BAM.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sample1.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  }
                ]
              },
              {
                "key": "text-track",
                "doc": "Write the same 10 bp bins as chromosome, start, end and depth in coverage.bedgraph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "coverage.bedgraph"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bedgraph"
                  }
                ]
              },
              {
                "key": "per-million",
                "doc": "Write CPM with an extra multiplier of two. Each unit of raw depth becomes 250000 on this fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "cpm.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "CPM"
                  },
                  {
                    "ref": {
                      "input": "multiplier"
                    },
                    "value": 2.0
                  }
                ]
              },
              {
                "key": "onefold",
                "doc": "Write onefold genomic coverage using the fixture's 1000 effective bases. A unit of raw depth becomes 2.5.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "rpgc.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "normalization"
                    },
                    "value": "RPGC"
                  },
                  {
                    "ref": {
                      "input": "effective_size"
                    },
                    "value": 1000
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The numeric signal is stored at the chosen destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "output_file",
            "label": "Output signal",
            "doc": "Read the coverage from the named bigWig or the fourth column of the bedGraph. Summing per-base depth gives 400 for the first small release BAM.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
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
      "id": "#bam-compare",
      "class": "CommandLineTool",
      "label": "Compare coverages from two BAMs",
      "doc": "Compute a signal from corresponding bins in two alignment files. The example subtracts the second raw signal from the first using scale factors of one.",
      "baseCommand": [
        "taf-deeptools",
        "bamCompare"
      ],
      "inputs": [
        {
          "id": "first",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfile1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfile1",
            "short": "-b1"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "second",
          "label": "Indexed alignment sample2",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--bamfile2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample2.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfile2",
            "short": "-b2"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Output signal",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the output track in coordinate order. Confirm the operation and scale factors before interpreting either the sign or magnitude.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bam-difference.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "format",
          "label": "Track format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bigwig",
                "bedgraph"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileFormat"
          },
          "doc": "Purpose: Choose how to store the result.\nValue: bigwig yields a binary indexed track. bedgraph yields four text columns.\nIf omitted: Write bigwig.\nConditions: Choose a matching output filename extension to make retrieval clear.\nExample: Use bedgraph for coverage.bedgraph.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileFormat",
            "short": "-of"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 50 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "operation",
          "label": "Operation on the two signals",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "log2",
                "ratio",
                "subtract",
                "add",
                "mean",
                "reciprocal_ratio",
                "first",
                "second"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--operation"
          },
          "doc": "Purpose: Combine the first and second sample in input order.\nValue: Use log2 or ratio for relative signal, subtract or add for signed difference or sum, mean for their arithmetic mean, reciprocal_ratio for signed fold change, or first/second for the corresponding scaled track.\nIf omitted: Use log2.\nConditions: Zero denominators depend on pseudocount and sampling settings. Subtraction does not use the ratio pseudocount.\nExample: Use subtract to compute the first signal minus the second.",
          "taffish:cli": {
            "origin": "local",
            "long": "--operation"
          }
        },
        {
          "id": "factors",
          "label": "Explicit sample scale factors",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--scaleFactors",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Assign a multiplier to each alignment sample in order.\nValue: One colon-separated pair of numeric multipliers, first:second.\nIf omitted: Use the native scaling method, readCount by default.\nConditions: Explicit factors take precedence over estimation. Two factors of one preserve the unscaled counts.\nExample: Use 1:1 for the two release BAMs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaleFactors"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The numeric signal is stored at the chosen destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Output signal",
          "doc": "Read the output track in coordinate order. Confirm the operation and scale factors before interpreting either the sign or magnitude.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The numeric signal is stored at the chosen destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --centerReads, --effectiveGenomeSize, --exactScaling, --extendReads/-e, --help/-h, --ignoreDuplicates, --ignoreForNormalization/-ignore, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --normalizeUsing, --numberOfProcessors/-p, --numberOfSamples/-n, --pseudocount, --region/-r, --samFlagExclude, --samFlagInclude, --sampleLength/-l, --scaleFactorsMethod, --skipNonCoveredRegions/--skipNAs, --skipZeroOverZero, --smoothLength, --verbose/-v, --version"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "format"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "operation"
              },
              {
                "input": "factors"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "signal",
            "label": "Compare coverages from two BAMs",
            "doc": "Compute a signal from corresponding bins in two alignment files. The example subtracts the second raw signal from the first using scale factors of one. Read the output track in coordinate order. Confirm the operation and scale factors before interpreting either the sign or magnitude.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "operation"
              },
              {
                "input": "factors"
              }
            ],
            "common": [
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "operation"
              },
              {
                "input": "factors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compute a signal from corresponding bins in two alignment files. The example subtracts the second raw signal from the first using scale factors of one. Read the output track in coordinate order. Confirm the operation and scale factors before interpreting either the sign or magnitude.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample2.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bam-difference.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bigwig"
                  },
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "subtract"
                  },
                  {
                    "ref": {
                      "input": "factors"
                    },
                    "value": "1:1"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The numeric signal is stored at the chosen destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Output signal",
            "doc": "Read the output track in coordinate order. Confirm the operation and scale factors before interpreting either the sign or magnitude.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#bigwig-compare",
      "class": "CommandLineTool",
      "label": "Compare two signal tracks",
      "doc": "Combine two existing bigWig signals in corresponding bins. For subtraction the first track is the minuend.",
      "baseCommand": [
        "taf-deeptools",
        "bigwigCompare"
      ],
      "inputs": [
        {
          "id": "first",
          "label": "Signal track sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bigwig1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: One binary bigWig file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Use sample1.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig1",
            "short": "-b1"
          }
        },
        {
          "id": "second",
          "label": "Signal track sample2",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--bigwig2",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: One binary bigWig file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Use sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwig2",
            "short": "-b2"
          }
        },
        {
          "id": "output",
          "label": "Output signal",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The default merged writer omitted the final 50 bases of a zero difference on the release fixture. The fixed-step option retained each of those zero bins.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use difference.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "format",
          "label": "Track format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bigwig",
                "bedgraph"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileFormat"
          },
          "doc": "Purpose: Choose how to store the result.\nValue: bigwig yields a binary indexed track. bedgraph yields four text columns.\nIf omitted: Write bigwig.\nConditions: Choose a matching output filename extension to make retrieval clear.\nExample: Use bedgraph for coverage.bedgraph.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileFormat",
            "short": "-of"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 50 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "operation",
          "label": "Operation on the two signals",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "log2",
                "ratio",
                "subtract",
                "add",
                "mean",
                "reciprocal_ratio",
                "first",
                "second"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--operation"
          },
          "doc": "Purpose: Combine the first and second sample in input order.\nValue: Use log2 or ratio for relative signal, subtract or add for signed difference or sum, mean for their arithmetic mean, reciprocal_ratio for signed fold change, or first/second for the corresponding scaled track.\nIf omitted: Use log2.\nConditions: Zero denominators depend on pseudocount and sampling settings. Subtraction does not use the ratio pseudocount.\nExample: Use subtract to compute the first signal minus the second.",
          "taffish:cli": {
            "origin": "local",
            "long": "--operation"
          }
        },
        {
          "id": "fixed_step",
          "label": "Store each bin separately",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--fixedStep"
          },
          "doc": "Purpose: Write each output bin as its own interval.\nValue: A switch taking no value.\nIf omitted: Merge adjacent bins with equal values.\nConditions: In the released fixture the merged writer omits the last all-zero run. Check interval presence when zeros matter.\nExample: Enable --fixedStep with a 10 bp bin to store the terminal five zero bins.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fixedStep"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The numeric signal is stored at the chosen destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Output signal",
          "doc": "The default merged writer omitted the final 50 bases of a zero difference on the release fixture. The fixed-step option retained each of those zero bins.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The numeric signal is stored at the chosen destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --numberOfProcessors/-p, --pseudocount, --region/-r, --scaleFactors, --skipNonCoveredRegions/--skipNAs, --skipZeroOverZero, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "format"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "operation"
              },
              {
                "input": "fixed_step"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "signal",
            "label": "Compare two signal tracks",
            "doc": "Combine two existing bigWig signals in corresponding bins. For subtraction the first track is the minuend. The default merged writer omitted the final 50 bases of a zero difference on the release fixture. The fixed-step option retained each of those zero bins.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "operation"
              },
              {
                "input": "fixed_step"
              }
            ],
            "common": [
              {
                "input": "first"
              },
              {
                "input": "second"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "operation"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Combine two existing bigWig signals in corresponding bins. For subtraction the first track is the minuend. The default merged writer omitted the final 50 bases of a zero difference on the release fixture. The fixed-step option retained each of those zero bins.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bw"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample2.bw"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "difference.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bigwig"
                  },
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "subtract"
                  }
                ]
              },
              {
                "key": "explicit-zeros",
                "doc": "Store every 10 bp difference bin in fixed.bw, including the terminal zero run.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "first"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bw"
                    }
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample2.bw"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "fixed.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bigwig"
                  },
                  {
                    "ref": {
                      "input": "operation"
                    },
                    "value": "subtract"
                  },
                  {
                    "ref": {
                      "input": "fixed_step"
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
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The numeric signal is stored at the chosen destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Output signal",
            "doc": "The default merged writer omitted the final 50 bases of a zero difference on the release fixture. The fixed-step option retained each of those zero bins.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigCompare-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#bigwig-average",
      "class": "CommandLineTool",
      "label": "Average signal tracks",
      "doc": "Compute the arithmetic mean of the supplied bigWig signals in each bin.",
      "baseCommand": [
        "taf-deeptools",
        "bigwigAverage"
      ],
      "inputs": [
        {
          "id": "tracks",
          "label": "Signal tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bigwigs",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: An ordered list of bigWig files, one argument per file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Supply sample1.bw followed by sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bigwigs",
            "short": "-b"
          }
        },
        {
          "id": "output",
          "label": "Output signal",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read binwise means from the new track. For the supplied pair, the merged bigWig ends at position 950 although both inputs have stored zero signal through position 1000.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use mean.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "format",
          "label": "Track format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "bigwig",
                "bedgraph"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--outFileFormat"
          },
          "doc": "Purpose: Choose how to store the result.\nValue: bigwig yields a binary indexed track. bedgraph yields four text columns.\nIf omitted: Write bigwig.\nConditions: Choose a matching output filename extension to make retrieval clear.\nExample: Use bedgraph for coverage.bedgraph.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileFormat",
            "short": "-of"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 50 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "factors",
          "label": "Per-track multipliers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--scaleFactors",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Scale each input track before calculating its mean.\nValue: One colon-separated number per bigWig in input order.\nIf omitted: Give all inputs a multiplier of one.\nConditions: The number of factors must match the number of input tracks.\nExample: Use 2:1 to double the first signal before averaging the two tracks.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scaleFactors"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The numeric signal is stored at the chosen destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Output signal",
          "doc": "Read binwise means from the new track. For the supplied pair, the merged bigWig ends at position 950 although both inputs have stored zero signal through position 1000.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The numeric signal is stored at the chosen destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read processing settings, warnings or failure diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --numberOfProcessors/-p, --region/-r, --skipNonCoveredRegions/--skipNAs, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "tracks"
              },
              {
                "input": "output"
              },
              {
                "input": "format"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "factors"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "tracks-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "tracks"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bigwigs.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "signal",
            "label": "Average signal tracks",
            "doc": "Compute the arithmetic mean of the supplied bigWig signals in each bin. Read binwise means from the new track. For the supplied pair, the merged bigWig ends at position 950 although both inputs have stored zero signal through position 1000.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tracks"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              },
              {
                "input": "factors"
              }
            ],
            "common": [
              {
                "input": "tracks"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "format"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compute the arithmetic mean of the supplied bigWig signals in each bin. Read binwise means from the new track. For the supplied pair, the merged bigWig ends at position 950 although both inputs have stored zero signal through position 1000.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tracks"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "mean.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bigwig"
                  }
                ]
              },
              {
                "key": "scaled",
                "doc": "Double the first track and average it with the second. Read the stored bins in weighted.bw.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tracks"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "weighted.bw"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "bigwig"
                  },
                  {
                    "ref": {
                      "input": "factors"
                    },
                    "value": "2:1"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The numeric signal is stored at the chosen destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read processing settings, warnings or failure diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "output_file",
            "label": "Output signal",
            "doc": "Read binwise means from the new track. For the supplied pair, the merged bigWig ends at position 950 although both inputs have stored zero signal through position 1000.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bigwigAverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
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
      "id": "#sieve-bam",
      "class": "CommandLineTool",
      "label": "Filter BAM alignments and account for rejected reads",
      "doc": "Keep selected alignments. Optionally write the reads that failed the filter and an exact count table.",
      "baseCommand": [
        "taf-deeptools",
        "alignmentSieve"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Retained BAM",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: A BAM of retained alignments. The release did not create a BAI index for this output.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use kept.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "include_flags",
          "label": "Required SAM flag bits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--samFlagInclude"
          },
          "doc": "Purpose: Select alignments carrying all of the requested SAM flag bits.\nValue: An integer SAM bit mask.\nIf omitted: Apply no inclusion mask.\nConditions: The mask acts on alignments. The metrics can count two alignments per properly paired fragment.\nExample: Use 64 to select the first mate.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samFlagInclude"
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
            "position": 20,
            "prefix": "--minMappingQuality"
          },
          "doc": "Purpose: Discard reads with MAPQ below the given threshold.\nValue: An integer SAM mapping quality.\nIf omitted: Do not apply a MAPQ threshold.\nConditions: The release fixture has MAPQ 60 for all eight alignments.\nExample: Use 30 to retain high-quality fixture records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minMappingQuality"
          }
        },
        {
          "id": "exclude_flags",
          "label": "SAM flags to exclude",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--samFlagExclude"
          },
          "doc": "Purpose: Discard alignments carrying any of these flag bits.\nValue: An integer SAM bit mask.\nIf omitted: Apply no exclusion mask.\nConditions: A mask of 16 excludes reverse-strand records.\nExample: Use 16 to keep the four forward alignments in the fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samFlagExclude"
          }
        },
        {
          "id": "remove_duplicates",
          "label": "Ignore duplicate positions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--ignoreDuplicates"
          },
          "doc": "Purpose: Count an alignment once per start and orientation under the native duplicate rule.\nValue: A switch taking no value.\nIf omitted: Retain alignments regardless of duplicated positions.\nConditions: For paired data, the mate positions also enter the comparison.\nExample: Enable --ignoreDuplicates when filtering forward.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignoreDuplicates"
          }
        },
        {
          "id": "rejected",
          "label": "Rejected BAM",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--filteredOutReads",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read alignments failing the filter from this separate BAM.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use rejected.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filteredOutReads"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "metrics",
          "label": "Filter counts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--filterMetrics",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read Reads Remaining and Total Initial Reads from sieve.tsv. The release example retained four of eight alignments.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sieve.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--filterMetrics"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "label",
          "label": "Metrics label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--label",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the name attached to the filter metrics row.\nValue: One text label.\nIf omitted: Use the input filename.\nConditions: The label changes the text report and leaves BAM record names intact.\nExample: Use first for sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--label",
            "short": "-l"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the result files in the job directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read any processing errors on stderr and check the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Retained BAM",
          "doc": "A BAM of retained alignments. The release did not create a BAI index for this output.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "rejected_file",
          "label": "Rejected BAM",
          "doc": "Read alignments failing the filter from this separate BAM.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "rejected.bam"
          }
        },
        {
          "id": "metrics_file",
          "label": "Filter counts",
          "doc": "Read Reads Remaining and Total Initial Reads from sieve.tsv. The release example retained four of eight alignments.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "sieve.tsv"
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
          "doc": "Read the result files in the job directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read any processing errors on stderr and check the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --ATACshift, --BED, --blackListFileName/-bl, --filterRNAstrand, --genomeChunkLength, --maxFragmentLength, --minFragmentLength, --numberOfProcessors/-p, --shift, --smartLabels, --verbose/-v, --version, -h/--help"
        ],
        "missingOutputs": [
          "The optional Rejected BAM is collected at rejected.bam. Read a different requested path in the job directory.",
          "The optional Filter counts is collected at sieve.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "exclude_flags"
              },
              {
                "input": "remove_duplicates"
              },
              {
                "input": "rejected"
              },
              {
                "input": "metrics"
              },
              {
                "input": "label"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "rejected-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "rejected"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --filteredOutReads.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rejected"
              }
            }
          },
          {
            "key": "metrics-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "metrics"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --filterMetrics.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "metrics"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "select",
            "label": "Filter BAM alignments and account for rejected reads",
            "doc": "Use SAM flag 64 to retain the four first mates. Read the rejected BAM for the four second mates and sieve.tsv for the totals.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "rejected"
              },
              {
                "input": "metrics"
              },
              {
                "input": "label"
              },
              {
                "input": "min_mapq"
              },
              {
                "input": "exclude_flags"
              },
              {
                "input": "remove_duplicates"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "rejected"
              },
              {
                "input": "metrics"
              },
              {
                "input": "label"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use SAM flag 64 to retain the four first mates. Read the rejected BAM for the four second mates and sieve.tsv for the totals.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "kept.bam"
                  },
                  {
                    "ref": {
                      "input": "include_flags"
                    },
                    "value": 64
                  },
                  {
                    "ref": {
                      "input": "rejected"
                    },
                    "value": "rejected.bam"
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "sieve.tsv"
                  },
                  {
                    "ref": {
                      "input": "label"
                    },
                    "value": "first"
                  }
                ]
              },
              {
                "key": "quality-and-strand",
                "doc": "Keep forward alignments with MAPQ at least 30 and ignore duplicate positions. Read the four retained records in forward.bam.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "forward.bam"
                  },
                  {
                    "ref": {
                      "input": "min_mapq"
                    },
                    "value": 30
                  },
                  {
                    "ref": {
                      "input": "exclude_flags"
                    },
                    "value": 16
                  },
                  {
                    "ref": {
                      "input": "remove_duplicates"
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
              "output_file",
              "rejected_file",
              "metrics_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the result files in the job directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read any processing errors on stderr and check the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "output_file",
            "label": "Retained BAM",
            "doc": "A BAM of retained alignments. The release did not create a BAI index for this output.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "rejected_file",
            "label": "Rejected BAM",
            "doc": "Read alignments failing the filter from this separate BAM.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rejected"
              }
            }
          },
          {
            "key": "metrics_file",
            "label": "Filter counts",
            "doc": "Read Reads Remaining and Total Initial Reads from sieve.tsv. The release example retained four of eight alignments.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "metrics"
              }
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
      "id": "#sieve-bed",
      "class": "CommandLineTool",
      "label": "Export paired fragment intervals",
      "doc": "Read indexed paired alignments and write fragment coordinates in the three-column MACS2 BEDPE convention.",
      "baseCommand": [
        "taf-deeptools",
        "alignmentSieve",
        "--BED"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bam",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bam",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "output",
          "label": "Retained fragments",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: One fragment per line with chromosome, zero-based start and exclusive end. The release emits three columns.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fragments.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "atac_shift",
          "label": "Apply paired-end coordinate shifts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--ATACshift"
          },
          "doc": "Purpose: Apply the native strand-dependent ATAC-seq offsets to the fragment ends.\nValue: A switch taking no value.\nIf omitted: Leave each fragment at its original coordinates.\nConditions: This shift needs properly paired alignments and removes fragments that become too short.\nExample: Enable --ATACshift for shifted.bed. The fixture's first interval changes from [100,250) to [104,245).",
          "taffish:cli": {
            "origin": "local",
            "long": "--ATACshift"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the result files in the job directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read any processing errors on stderr and check the exit status.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Retained fragments",
          "doc": "One fragment per line with chromosome, zero-based start and exclusive end. The release emits three columns.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the result files in the job directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read any processing errors on stderr and check the exit status."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --filterMetrics, --filterRNAstrand, --filteredOutReads, --genomeChunkLength, --ignoreDuplicates, --label/-l, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --samFlagExclude, --samFlagInclude, --shift, --smartLabels, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "atac_shift"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "coordinates",
            "label": "Export paired fragment intervals",
            "doc": "Read indexed paired alignments and write fragment coordinates in the three-column MACS2 BEDPE convention. Read three columns from the chosen BED file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              },
              {
                "input": "atac_shift"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read indexed paired alignments and write fragment coordinates in the three-column MACS2 BEDPE convention. Read three columns from the chosen BED file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "fragments.bed"
                  }
                ]
              },
              {
                "key": "shift",
                "doc": "Shift the same four paired fragments and read the adjusted start and end in shifted.bed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "shifted.bed"
                  },
                  {
                    "ref": {
                      "input": "atac_shift"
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
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the result files in the job directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read any processing errors on stderr and check the exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "output_file",
            "label": "Retained fragments",
            "doc": "One fragment per line with chromosome, zero-based start and exclusive end. The release emits three columns.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/alignmentSieve-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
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
      "id": "#estimate-filtering",
      "class": "CommandLineTool",
      "label": "Estimate read filtering on the console",
      "doc": "Summarize the effect of read filters on indexed alignments.",
      "baseCommand": [
        "taf-deeptools",
        "estimateReadFiltering"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--sampleLabels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampleLabels"
          }
        },
        {
          "id": "include_flags",
          "label": "Required SAM flag bits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--samFlagInclude"
          },
          "doc": "Purpose: Select alignments carrying all of the requested SAM flag bits.\nValue: An integer SAM bit mask.\nIf omitted: Apply no inclusion mask.\nConditions: The mask acts on alignments. The metrics can count two alignments per properly paired fragment.\nExample: Use 64 to select the first mate.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samFlagInclude"
          }
        },
        {
          "id": "bin_size",
          "label": "Sampling window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Set the size of sampled genome windows.\nValue: A positive integer in base pairs.\nIf omitted: Sample windows of 1000000 bases.\nConditions: Use the same sampling design to compare samples.\nExample: Use 1000 for the small release chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "gap",
          "label": "Gap between sampled bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--distanceBetweenBins"
          },
          "doc": "Purpose: Control the spacing of sampled windows.\nValue: A nonnegative integer in bases. Zero requests contiguous sampling.\nIf omitted: Use a gap of 10000 bases.\nConditions: Counts for several filter classes are estimates when only part of the genome is sampled.\nExample: Use 0 with a 1000 bp window to sample the complete small chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distanceBetweenBins",
            "short": "-n"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default console output is the table.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read argument and input diagnostics on stderr.",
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
          "doc": "The default console output is the table."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read argument and input diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --filterRNAstrand, --ignoreDuplicates, --minMappingQuality, --numberOfProcessors/-p, --outFile/-o, --samFlagExclude, --smartLabels, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --sampleLabels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "estimate",
            "label": "Estimate read filtering on the console",
            "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "include_flags"
                    },
                    "value": 64
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 0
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default console output is the table.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read argument and input diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#estimate-filtering-file",
      "class": "CommandLineTool",
      "label": "Write the read filtering estimate as a table",
      "doc": "Summarize the effect of read filters on indexed alignments.",
      "baseCommand": [
        "taf-deeptools",
        "estimateReadFiltering"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--sampleLabels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampleLabels"
          }
        },
        {
          "id": "include_flags",
          "label": "Required SAM flag bits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--samFlagInclude"
          },
          "doc": "Purpose: Select alignments carrying all of the requested SAM flag bits.\nValue: An integer SAM bit mask.\nIf omitted: Apply no inclusion mask.\nConditions: The mask acts on alignments. The metrics can count two alignments per properly paired fragment.\nExample: Use 64 to select the first mate.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samFlagInclude"
          }
        },
        {
          "id": "bin_size",
          "label": "Sampling window width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Set the size of sampled genome windows.\nValue: A positive integer in base pairs.\nIf omitted: Sample windows of 1000000 bases.\nConditions: Use the same sampling design to compare samples.\nExample: Use 1000 for the small release chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "gap",
          "label": "Gap between sampled bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--distanceBetweenBins"
          },
          "doc": "Purpose: Control the spacing of sampled windows.\nValue: A nonnegative integer in bases. Zero requests contiguous sampling.\nIf omitted: Use a gap of 10000 bases.\nConditions: Counts for several filter classes are estimates when only part of the genome is sampled.\nExample: Use 0 with a 1000 bp window to sample the complete small chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distanceBetweenBins",
            "short": "-n"
          }
        },
        {
          "id": "output",
          "label": "Filtering table",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--outFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use filter.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFile",
            "short": "-o"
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
          "doc": "Read the table at the supplied destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read argument and input diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Filtering table",
          "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the table at the supplied destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read argument and input diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --filterRNAstrand, --ignoreDuplicates, --minMappingQuality, --numberOfProcessors/-p, --samFlagExclude, --smartLabels, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --sampleLabels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "estimate",
            "label": "Write the read filtering estimate as a table",
            "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "include_flags"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "gap"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "include_flags"
                    },
                    "value": 64
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "filter.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the table at the supplied destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read argument and input diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Filtering table",
            "doc": "The tab-separated report starts with exact total/mapped counts, followed by sampled estimates. Reasons can overlap. Read Estimated mapped reads filtered and Missing Flags separately. Each is 4.0 of eight reads per sample in the first-mate example.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateReadFiltering-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#fragment-lengths",
      "class": "CommandLineTool",
      "label": "Summarize read and fragment lengths",
      "doc": "Use indexed BAMs to sample paired fragment and read lengths. Inspect both the number sampled and the units before comparing libraries.",
      "baseCommand": [
        "taf-deeptools",
        "bamPEFragmentSize"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--samplesLabel",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply one label per sample for a histogram. Console and table output accept a shorter list and use the BAM path for the remaining samples.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samplesLabel"
          }
        },
        {
          "id": "gap",
          "label": "Gap between sampled bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--distanceBetweenBins"
          },
          "doc": "Purpose: Choose the distance between windows used to measure lengths.\nValue: A nonnegative distance in bases.\nIf omitted: Use a gap of 1000000 bases.\nConditions: The release can decrease the gap when the initial sample is too small.\nExample: Use 0 for contiguous windows on the small release fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--distanceBetweenBins",
            "short": "-n"
          }
        },
        {
          "id": "table",
          "label": "Length statistics",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: A tab-delimited summary with fragment and read metrics for each sample. The fixture reports a fragment median of 150 bases and a read median of 50.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fragment-table.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Length frequencies",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outRawFragmentLengths",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read Size, Occurrences, and Sample. Each fixture reports four occurrences of fragment length 150 under its assigned sample label. When writing this file, the release example prints the BAM paths above its console summaries.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use lengths.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawFragmentLengths"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "figure",
          "label": "Length histogram",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--histogram",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: A plot of the fragment-length distribution at the named path.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fragment.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--histogram",
            "short": "-o"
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
          "doc": "The default output prints a labeled summary of the sampled fragment lengths and read lengths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect stderr for sampling diagnostics and input errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "table_file",
          "label": "Length statistics",
          "doc": "A tab-delimited summary with fragment and read metrics for each sample. The fixture reports a fragment median of 150 bases and a read median of 50.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "fragment-table.tsv"
          }
        },
        {
          "id": "raw_file",
          "label": "Length frequencies",
          "doc": "Read Size, Occurrences, and Sample. Each fixture reports four occurrences of fragment length 150 under its assigned sample label. When writing this file, the release example prints the BAM paths above its console summaries.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "lengths.tsv"
          }
        },
        {
          "id": "figure_file",
          "label": "Length histogram",
          "doc": "A plot of the fragment-length distribution at the named path.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "fragment.png"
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
          "doc": "The default output prints a labeled summary of the sampled fragment lengths and read lengths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for sampling diagnostics and input errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --binSize/-bs, --blackListFileName/-bl, --logScale, --maxFragmentLength, --numberOfProcessors/-p, --plotFileFormat, --plotTitle/-T, --verbose, --version, -h/--help"
        ],
        "missingOutputs": [
          "The optional Length statistics is collected at fragment-table.tsv. Read a different requested path in the job directory.",
          "The optional Length frequencies is collected at lengths.tsv. Read a different requested path in the job directory.",
          "The optional Length histogram is collected at fragment.png. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "gap"
              },
              {
                "input": "table"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --samplesLabel.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply one label per sample for a histogram. Console and table output accept a shorter list and use the BAM path for the remaining samples.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "labels"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "figure"
                  }
                }
              ]
            }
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
            "doc": "Give a nonempty destination name for --table.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
            }
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawFragmentLengths.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --histogram.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "lengths",
            "label": "Read fragment and read lengths",
            "doc": "Read labeled lengths and sample sizes from the console.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "gap"
              },
              {
                "input": "table"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "gap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read labeled lengths and sample sizes from the console.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "partial-labels",
                "doc": "Give the first BAM a custom name and read the second BAM path in the console summary.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first"
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "files",
                "doc": "Also save detailed statistics, the frequency table and a PNG histogram.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "gap"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "fragment-table.tsv"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "lengths.tsv"
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "fragment.png"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "table_file",
              "raw_file",
              "figure_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default output prints a labeled summary of the sampled fragment lengths and read lengths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for sampling diagnostics and input errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "table_file",
            "label": "Length statistics",
            "doc": "A tab-delimited summary with fragment and read metrics for each sample. The fixture reports a fragment median of 150 bases and a read median of 50.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
            }
          },
          {
            "key": "raw_file",
            "label": "Length frequencies",
            "doc": "Read Size, Occurrences, and Sample. Each fixture reports four occurrences of fragment length 150 under its assigned sample label. When writing this file, the release example prints the BAM paths above its console summaries.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure_file",
            "label": "Length histogram",
            "doc": "A plot of the fragment-length distribution at the named path.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/bamPEFragmentSize-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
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
      "id": "#coverage-threshold",
      "class": "CommandLineTool",
      "label": "Measure the fraction of sampled bases reaching a depth",
      "doc": "Calculate per-base coverage and report the percentage of sampled genome positions at or above a threshold.",
      "baseCommand": [
        "taf-deeptools",
        "plotCoverage"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "positions",
          "label": "Number of positions to sample",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--numberOfSamples"
          },
          "doc": "Purpose: Set how many one-base positions to sample across the reference.\nValue: A positive integer measuring positions.\nIf omitted: Request 1000000 positions.\nConditions: Only the sampled positions enter the denominator. Use the BED form for a named interval set.\nExample: Use 1000 for the example's 1000-base chromosome.",
          "taffish:cli": {
            "origin": "local",
            "long": "--numberOfSamples",
            "short": "-n"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum read depth",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--coverageThresholds"
          },
          "doc": "Purpose: Count positions whose coverage equals or exceeds this depth.\nValue: One integer number of reads per base in this form.\nIf omitted: Supply a threshold to obtain percentage rows. This task requires one.\nConditions: The native CLI accepts additional thresholds by repeating the flag once per value. Separate unprefixed values after the first are rejected.\nExample: Use 1 for the percentage of bases covered by at least one alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coverageThresholds",
            "short": "-ct"
          }
        },
        {
          "id": "metrics",
          "label": "Depth percentages",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outCoverageMetrics",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read Sample, Threshold and Percent in the tab-separated output. With all 1000 fixture positions sampled, 39 percent of the first sample and 40 percent of the second reach depth one.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sampled-metrics.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outCoverageMetrics"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Per-base data",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sampled.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "figure",
          "label": "Coverage plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the distribution and cumulative fractions in the saved coverage figure.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sampled.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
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
          "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read coverage, argument and plotting diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "metrics_file",
          "label": "Depth percentages",
          "doc": "Read Sample, Threshold and Percent in the tab-separated output. With all 1000 fixture positions sampled, 39 percent of the first sample and 40 percent of the second reach depth one.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.metrics)"
          }
        },
        {
          "id": "raw_file",
          "label": "Per-base data",
          "doc": "Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "sampled.tsv"
          }
        },
        {
          "id": "figure_file",
          "label": "Coverage plot",
          "doc": "Read the distribution and cumulative fractions in the saved coverage figure.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "sampled.png"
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
          "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read coverage, argument and plotting diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The typed form binds one --coverageThresholds value. Repeat the option in the native CLI for several thresholds.",
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --BED, --blackListFileName/-bl, --centerReads, --extendReads/-e, --help/-h, --ignoreDuplicates, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --plotFileFormat, --plotHeight, --plotTitle/-T, --plotWidth, --region/-r, --samFlagExclude, --samFlagInclude, --skipZeros, --smartLabels, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Per-base data is collected at sampled.tsv. Read a different requested path in the job directory.",
          "The optional Coverage plot is collected at sampled.png. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "positions"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "metrics-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "metrics"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outCoverageMetrics.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "depth",
            "label": "Measure the fraction of sampled bases reaching a depth",
            "doc": "With all 1000 fixture positions sampled, 39 percent of the first sample and 40 percent of the second reach depth one. Read the percentage table and use the raw coordinate data to verify the denominator.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "positions"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "positions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With all 1000 fixture positions sampled, 39 percent of the first sample and 40 percent of the second reach depth one. Read the percentage table and use the raw coordinate data to verify the denominator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "sampled-metrics.tsv"
                  },
                  {
                    "ref": {
                      "input": "positions"
                    },
                    "value": 1000
                  }
                ]
              },
              {
                "key": "with-data",
                "doc": "Return the coordinate table and coverage plot along with the threshold percentages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "sampled-metrics.tsv"
                  },
                  {
                    "ref": {
                      "input": "positions"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "sampled.tsv"
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "sampled.png"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "metrics_file",
              "raw_file",
              "figure_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read coverage, argument and plotting diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "metrics_file",
            "label": "Depth percentages",
            "doc": "Read Sample, Threshold and Percent in the tab-separated output. With all 1000 fixture positions sampled, 39 percent of the first sample and 40 percent of the second reach depth one.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Per-base data",
            "doc": "Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure_file",
            "label": "Coverage plot",
            "doc": "Read the distribution and cumulative fractions in the saved coverage figure.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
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
      "id": "#coverage-threshold-bed",
      "class": "CommandLineTool",
      "label": "Measure the fraction of BED bases reaching a depth",
      "doc": "Calculate per-base coverage and report the percentage of BED positions at or above a threshold.",
      "baseCommand": [
        "taf-deeptools",
        "plotCoverage"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "regions",
          "label": "BED intervals to sample",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--BED",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Restrict the denominator to positions inside the supplied BED intervals.\nValue: One or more BED files with coordinates from the BAM assembly. Each path is a separate argument.\nIf omitted: This form requires regions. Use the genome sampling form to omit them.\nConditions: The BED selection takes precedence over --numberOfSamples. The raw table can have one line per base.\nExample: Use regions.bed with the three small regions.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BED"
          }
        },
        {
          "id": "threshold",
          "label": "Minimum read depth",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--coverageThresholds"
          },
          "doc": "Purpose: Count positions whose coverage equals or exceeds this depth.\nValue: One integer number of reads per base in this form.\nIf omitted: Supply a threshold to obtain percentage rows. This task requires one.\nConditions: The native CLI accepts additional thresholds by repeating the flag once per value. Separate unprefixed values after the first are rejected.\nExample: Use 1 for the percentage of bases covered by at least one alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coverageThresholds",
            "short": "-ct"
          }
        },
        {
          "id": "metrics",
          "label": "Depth percentages",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outCoverageMetrics",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read Sample, Threshold and Percent in the tab-separated output. The fixture includes 540 bases in three BED regions. At depth one, its two percentages are 46.296 and 35.185.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bed-metrics.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outCoverageMetrics"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Per-base data",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bed.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "figure",
          "label": "Coverage plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the distribution and cumulative fractions in the saved coverage figure.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bed.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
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
          "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read coverage, argument and plotting diagnostics on stderr.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "metrics_file",
          "label": "Depth percentages",
          "doc": "Read Sample, Threshold and Percent in the tab-separated output. The fixture includes 540 bases in three BED regions. At depth one, its two percentages are 46.296 and 35.185.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.metrics)"
          }
        },
        {
          "id": "raw_file",
          "label": "Per-base data",
          "doc": "Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bed.tsv"
          }
        },
        {
          "id": "figure_file",
          "label": "Coverage plot",
          "doc": "Read the distribution and cumulative fractions in the saved coverage figure.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bed.png"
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
          "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read coverage, argument and plotting diagnostics on stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The typed form binds one --coverageThresholds value. Repeat the option in the native CLI for several thresholds.",
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --centerReads, --extendReads/-e, --help/-h, --ignoreDuplicates, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --numberOfSamples/-n, --plotFileFormat, --plotHeight, --plotTitle/-T, --plotWidth, --region/-r, --samFlagExclude, --samFlagInclude, --skipZeros, --smartLabels, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Per-base data is collected at bed.tsv. Read a different requested path in the job directory.",
          "The optional Coverage plot is collected at bed.png. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "regions"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --BED.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "metrics-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "metrics"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outCoverageMetrics.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "depth",
            "label": "Measure the fraction of BED bases reaching a depth",
            "doc": "The fixture includes 540 bases in three BED regions. At depth one, its two percentages are 46.296 and 35.185. Read the percentage table and use the raw coordinate data to verify the denominator.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "regions"
              },
              {
                "input": "raw"
              },
              {
                "input": "figure"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "threshold"
              },
              {
                "input": "metrics"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The fixture includes 540 bases in three BED regions. At depth one, its two percentages are 46.296 and 35.185. Read the percentage table and use the raw coordinate data to verify the denominator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "bed-metrics.tsv"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "with-data",
                "doc": "Return the coordinate table and coverage plot along with the threshold percentages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "bed-metrics.tsv"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "bed.tsv"
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "bed.png"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "metrics_file",
              "raw_file",
              "figure_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the percentage table at the selected destination. A PNG and a coordinate table can be written separately.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read coverage, argument and plotting diagnostics on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "metrics_file",
            "label": "Depth percentages",
            "doc": "Read Sample, Threshold and Percent in the tab-separated output. The fixture includes 540 bases in three BED regions. At depth one, its two percentages are 46.296 and 35.185.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Per-base data",
            "doc": "Read chromosome, zero-based start, exclusive end and depth per sample. Each measured base has one coordinate row.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "figure_file",
            "label": "Coverage plot",
            "doc": "Read the distribution and cumulative fractions in the saved coverage figure.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCoverage-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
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
      "id": "#bam-summary-bins",
      "class": "CommandLineTool",
      "label": "Summarize BAM counts in regular windows",
      "doc": "Summarize counts of overlapping alignment records across regular windows, preserving the input sample order.",
      "baseCommand": [
        "taf-deeptools",
        "multiBamSummary",
        "bins"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 10000 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 100 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "output",
          "label": "Summary matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bam-bins.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Coordinate table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bam-bins.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Summary matrix",
          "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "raw_file",
          "label": "Coordinate table",
          "doc": "TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bam-bins.tsv"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --centerReads, --distanceBetweenBins/-n, --extendReads/-e, --genomeChunkSize, --help/-h, --ignoreDuplicates, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --region/-r, --samFlagExclude, --samFlagInclude, --scalingFactors, --smartLabels, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Coordinate table is collected at bam-bins.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "sources-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "sources"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "summary",
            "label": "Summarize BAM counts in regular windows",
            "doc": "Summarize counts of overlapping alignment records across regular windows, preserving the input sample order. The 1000-base chromosome yields ten 100-base rows and two sample columns. Inspect the NPZ and coordinate table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "bin_size"
              }
            ],
            "common": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "bin_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Summarize counts of overlapping alignment records across regular windows, preserving the input sample order. The 1000-base chromosome yields ten 100-base rows and two sample columns. Inspect the NPZ and coordinate table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bam-bins.npz"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "bam-bins.tsv"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 100
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file",
              "raw_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Summary matrix",
            "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Coordinate table",
            "doc": "TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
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
      "id": "#bam-summary-regions",
      "class": "CommandLineTool",
      "label": "Summarize BAM counts in supplied intervals",
      "doc": "Summarize counts of overlapping alignment records across supplied intervals, preserving the input sample order.",
      "baseCommand": [
        "taf-deeptools",
        "multiBamSummary",
        "BED-file"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--BED",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Select the supplied intervals as rows for the summary.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BED"
          }
        },
        {
          "id": "output",
          "label": "Summary matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bam-BED-file.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Coordinate table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bam-BED-file.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Summary matrix",
          "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "raw_file",
          "label": "Coordinate table",
          "doc": "TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bam-BED-file.tsv"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --centerReads, --exonID, --extendReads/-e, --genomeChunkSize, --help/-h, --ignoreDuplicates, --maxFragmentLength, --metagene, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --region/-r, --samFlagExclude, --samFlagInclude, --scalingFactors, --smartLabels, --transcriptID, --transcript_id_designator, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Coordinate table is collected at bam-BED-file.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "regions"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "sources-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "sources"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --BED.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "summary",
            "label": "Summarize BAM counts in supplied intervals",
            "doc": "Summarize counts of overlapping alignment records across supplied intervals, preserving the input sample order. The fixture yields three rows and two sample columns. Inspect the NPZ and coordinate table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Summarize counts of overlapping alignment records across supplied intervals, preserving the input sample order. The fixture yields three rows and two sample columns. Inspect the NPZ and coordinate table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bam-BED-file.npz"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "bam-BED-file.tsv"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file",
              "raw_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Summary matrix",
            "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Coordinate table",
            "doc": "TSV with chromosome, zero-based start, end and sample columns containing counts of overlapping alignment records.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBamSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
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
      "id": "#bw-summary-bins",
      "class": "CommandLineTool",
      "label": "Summarize bigWig signal in regular windows",
      "doc": "Summarize mean signal values in each interval across regular windows, preserving the input sample order.",
      "baseCommand": [
        "taf-deeptools",
        "multiBigwigSummary",
        "bins"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Signal tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bwfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: An ordered list of bigWig files, one argument per file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Supply sample1.bw followed by sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bwfiles",
            "short": "-b"
          }
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 10000 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 100 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "output",
          "label": "Summary matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bw-bins.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Coordinate table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bw-bins.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Summary matrix",
          "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "raw_file",
          "label": "Coordinate table",
          "doc": "TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bw-bins.tsv"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --chromosomesToSkip, --distanceBetweenBins/-n, --help/-h, --numberOfProcessors/-p, --region/-r, --smartLabels, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Coordinate table is collected at bw-bins.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "sources-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bwfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "sources"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "summary",
            "label": "Summarize bigWig signal in regular windows",
            "doc": "Summarize mean signal values in each interval across regular windows, preserving the input sample order. The 1000-base chromosome yields ten 100-base rows and two sample columns. Inspect the NPZ and coordinate table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "bin_size"
              }
            ],
            "common": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "bin_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Summarize mean signal values in each interval across regular windows, preserving the input sample order. The 1000-base chromosome yields ten 100-base rows and two sample columns. Inspect the NPZ and coordinate table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bw-bins.npz"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "bw-bins.tsv"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 100
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file",
              "raw_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Summary matrix",
            "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Coordinate table",
            "doc": "TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--bins-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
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
      "id": "#bw-summary-regions",
      "class": "CommandLineTool",
      "label": "Summarize bigWig signal in supplied intervals",
      "doc": "Summarize mean signal values in each interval across supplied intervals, preserving the input sample order.",
      "baseCommand": [
        "taf-deeptools",
        "multiBigwigSummary",
        "BED-file"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Signal tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bwfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: An ordered list of bigWig files, one argument per file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Supply sample1.bw followed by sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bwfiles",
            "short": "-b"
          }
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--BED",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Select the supplied intervals as rows for the summary.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BED"
          }
        },
        {
          "id": "output",
          "label": "Summary matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bw-BED-file.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Coordinate table",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use bw-BED-file.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Summary matrix",
          "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          }
        },
        {
          "id": "raw_file",
          "label": "Coordinate table",
          "doc": "TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "bw-BED-file.tsv"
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
          "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --blackListFileName/-bl, --chromosomesToSkip, --exonID, --help/-h, --metagene, --numberOfProcessors/-p, --region/-r, --smartLabels, --transcriptID, --transcript_id_designator, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Coordinate table is collected at bw-BED-file.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "regions"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "sources-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bwfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "sources"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --BED.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "summary",
            "label": "Summarize bigWig signal in supplied intervals",
            "doc": "Summarize mean signal values in each interval across supplied intervals, preserving the input sample order. The fixture yields three rows and two sample columns. Inspect the NPZ and coordinate table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "sources"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "raw"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Summarize mean signal values in each interval across supplied intervals, preserving the input sample order. The fixture yields three rows and two sample columns. Inspect the NPZ and coordinate table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bw-BED-file.npz"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "bw-BED-file.tsv"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file",
              "raw_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the compressed array at the requested path. Any summary message on stdout is separate.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for skipped chromosomes, sample-count warnings or invalid inputs.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Summary matrix",
            "doc": "NPZ archive. Read matrix for numeric rows and labels for column order. Use this file with plotCorrelation or plotPCA. Supply several samples for comparisons between samples.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "raw_file",
            "label": "Coordinate table",
            "doc": "TSV with chromosome, zero-based start, end and sample columns containing mean signal values in each interval.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/multiBigwigSummary--BED-file-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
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
      "id": "#matrix-scale-regions",
      "class": "CommandLineTool",
      "label": "Scale region bodies to a common length",
      "doc": "Rescale each region body to a common width, then summarize each signal track in comparable bins.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrix",
        "scale-regions"
      ],
      "inputs": [
        {
          "id": "scores",
          "label": "Signal tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--scoreFileName",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: An ordered list of bigWig files, one argument per file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Supply sample1.bw followed by sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scoreFileName",
            "short": "-S"
          }
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--regionsFileName",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Choose the regions to include as matrix rows.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regionsFileName",
            "short": "-R"
          }
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--samplesLabel",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samplesLabel"
          }
        },
        {
          "id": "body_length",
          "label": "Scaled body length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--regionBodyLength"
          },
          "doc": "Purpose: Divide each body into the number of bins implied by this common width.\nValue: A length in base pairs, divisible by the chosen bin size.\nIf omitted: Scale bodies to 1000 bases.\nConditions: All regions use the same output width regardless of their original genomic length.\nExample: Use 100 with 10-base bins for ten body bins.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regionBodyLength",
            "short": "-m"
          }
        },
        {
          "id": "before",
          "label": "Upstream width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--beforeRegionStartLength"
          },
          "doc": "Purpose: Set the upstream flank around the selected point or region body.\nValue: A length in base pairs. Zero omits that flank.\nIf omitted: Use 0 bases.\nConditions: A nonzero width should be divisible by the bin size. A reference-point window needs bins on at least one side.\nExample: Use 0 bases in this example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--beforeRegionStartLength",
            "short": "-b"
          }
        },
        {
          "id": "after",
          "label": "Downstream width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--afterRegionStartLength"
          },
          "doc": "Purpose: Set the downstream flank around the selected point or region body.\nValue: A length in base pairs. Zero omits that flank.\nIf omitted: Use 0 bases.\nConditions: A nonzero width should be divisible by the bin size. A reference-point window needs bins on at least one side.\nExample: Use 0 bases in this example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--afterRegionStartLength",
            "short": "-a"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 10 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "output",
          "label": "Compressed signal matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use scale-regions.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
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
          "doc": "The labeled result is a compressed matrix at the named destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Compressed signal matrix",
          "doc": "Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The labeled result is a compressed matrix at the named destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --averageTypeBins, --blackListFileName/-bl, --endLabel, --exonID, --maxThreshold, --metagene, --minThreshold, --missingDataAsZero, --numberOfProcessors/-p, --outFileNameMatrix, --outFileSortedRegions, --quiet/-q, --scale, --skipZeros, --smartLabels, --sortRegions, --sortUsing, --sortUsingSamples, --startLabel, --transcriptID, --transcript_id_designator, --unscaled3prime, --unscaled5prime, --verbose, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "body_length"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "scores-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "scores"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --scoreFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --regionsFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --samplesLabel.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "scores"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matrix",
            "label": "Scale region bodies to a common length",
            "doc": "Rescale each region body to a common width, then summarize each signal track in comparable bins. The example has three regions and ten values per sample and region.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "body_length"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              }
            ],
            "common": [
              {
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "body_length"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Rescale each region body to a common width, then summarize each signal track in comparable bins. The example has three regions and ten values per sample and region.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "scale-regions.gz"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "body_length"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "before"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "after"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The labeled result is a compressed matrix at the named destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Compressed signal matrix",
            "doc": "Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--scale-regions-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-reference-point",
      "class": "CommandLineTool",
      "label": "Center a signal matrix on a reference point",
      "doc": "Align rows on a start, end or center and divide the flanking windows into bins.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrix",
        "reference-point"
      ],
      "inputs": [
        {
          "id": "scores",
          "label": "Signal tracks",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--scoreFileName",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the stored numeric signal over reference intervals.\nValue: An ordered list of bigWig files, one argument per file.\nIf omitted: Supply the signal input for this calculation.\nConditions: Use the same coordinate assembly for every track. A missing interval and a stored zero can give different results.\nExample: Supply sample1.bw followed by sample2.bw.",
          "taffish:cli": {
            "origin": "local",
            "long": "--scoreFileName",
            "short": "-S"
          }
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--regionsFileName",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Choose the regions to include as matrix rows.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regionsFileName",
            "short": "-R"
          }
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--samplesLabel",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samplesLabel"
          }
        },
        {
          "id": "point",
          "label": "Reference point",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "TSS",
                "TES",
                "center"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--referencePoint"
          },
          "doc": "Purpose: Choose the coordinate around which each region is aligned.\nValue: TSS selects the transcriptional start, TES the end, and center the midpoint.\nIf omitted: Use TSS.\nConditions: The sample plot label can still say TSS. Set a suitable plot label when displaying a different reference.\nExample: Use center for bins around the midpoint.",
          "taffish:cli": {
            "origin": "local",
            "long": "--referencePoint"
          }
        },
        {
          "id": "before",
          "label": "Upstream width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--beforeRegionStartLength"
          },
          "doc": "Purpose: Set the upstream flank around the selected point or region body.\nValue: A length in base pairs. Zero omits that flank.\nIf omitted: Use 500 bases.\nConditions: A nonzero width should be divisible by the bin size. A reference-point window needs bins on at least one side.\nExample: Use 50 bases in this example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--beforeRegionStartLength",
            "short": "-b"
          }
        },
        {
          "id": "after",
          "label": "Downstream width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--afterRegionStartLength"
          },
          "doc": "Purpose: Set the downstream flank around the selected point or region body.\nValue: A length in base pairs. Zero omits that flank.\nIf omitted: Use 1500 bases.\nConditions: A nonzero width should be divisible by the bin size. A reference-point window needs bins on at least one side.\nExample: Use 50 bases in this example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--afterRegionStartLength",
            "short": "-a"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 10 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "output",
          "label": "Compressed signal matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 40,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use reference-point.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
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
          "doc": "The labeled result is a compressed matrix at the named destination.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Compressed signal matrix",
          "doc": "Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "The labeled result is a compressed matrix at the named destination."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --averageTypeBins, --blackListFileName/-bl, --exonID, --maxThreshold, --metagene, --minThreshold, --missingDataAsZero, --nanAfterEnd, --numberOfProcessors/-p, --outFileNameMatrix, --outFileSortedRegions, --quiet/-q, --scale, --skipZeros, --smartLabels, --sortRegions, --sortUsing, --sortUsingSamples, --transcriptID, --transcript_id_designator, --verbose, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "point"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "scores-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "scores"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --scoreFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --regionsFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --samplesLabel.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "scores"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matrix",
            "label": "Center a signal matrix on a reference point",
            "doc": "Align rows on a start, end or center and divide the flanking windows into bins. The example has three regions and ten values per sample and region.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "point"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              }
            ],
            "common": [
              {
                "input": "scores"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "output"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "point"
              },
              {
                "input": "before"
              },
              {
                "input": "after"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Align rows on a start, end or center and divide the flanking windows into bins. The example has three regions and ten values per sample and region.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "reference-point.gz"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "point"
                    },
                    "value": "center"
                  },
                  {
                    "ref": {
                      "input": "before"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "after"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "preserve-names",
                "doc": "Use six-column BED and inspect the fourth column of the decompressed matrix for region_a, region_b and region_c.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "scores"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bw"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bw"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "labelled.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "labelled.gz"
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "point"
                    },
                    "value": "center"
                  },
                  {
                    "ref": {
                      "input": "before"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "after"
                    },
                    "value": 50
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The labeled result is a compressed matrix at the named destination.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for unmatched chromosomes, discarded regions and incompatible widths.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Compressed signal matrix",
            "doc": "Read the metadata header for sample labels and bin boundaries. Rows start with six region columns followed by signal bins per sample. The supplied four-column BED produced coordinate row names. Appending score and strand to make a six-column BED preserved the original names.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrix--reference-point-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-heatmap",
      "class": "CommandLineTool",
      "label": "Draw a heatmap of region scores",
      "doc": "Draw one heatmap of binned regions with the labels and groups from the native matrix.",
      "baseCommand": [
        "taf-deeptools",
        "plotHeatmap"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use scale-regions.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "plot",
          "label": "Signal figure",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use heatmap.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "title",
          "label": "Figure title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--plotTitle",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Print a title above the generated image.\nValue: One text argument which may contain spaces.\nIf omitted: Leave the title empty.\nConditions: The title is a display label and does not change matrix values.\nExample: Use Region signal.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotTitle",
            "short": "-T"
          }
        },
        {
          "id": "dpi",
          "label": "Figure resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set the saved image resolution.\nValue: A positive number of dots per inch.\nIf omitted: Use 200 dpi.\nConditions: For PNG this affects pixel dimensions and file size.\nExample: Use 100 dpi for the smaller example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        },
        {
          "id": "colors",
          "label": "Heatmap color maps",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--colorMap",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Choose Matplotlib color maps in the order of the heatmaps.\nValue: One or more installed color-map names.\nIf omitted: Use the native default palette.\nConditions: The program recycles the maps when there are more panels than map names.\nExample: Use viridis.",
          "taffish:cli": {
            "origin": "local",
            "long": "--colorMap"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The figure is written to the named plot file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for plotting diagnostics and warnings.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "plot_file",
          "label": "Signal figure",
          "doc": "Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.plot)"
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
          "doc": "The figure is written to the named plot file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for plotting diagnostics and warnings."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --alpha, --averageTypeSummaryPlot, --boxAroundHeatmaps, --clusterUsingSamples, --colorList, --colorNumber, --endLabel, --hclust, --heatmapHeight, --heatmapWidth, --help/-h, --interpolationMethod, --kmeans, --labelRotation, --legendLocation, --linesAtTickMarks, --missingDataColor, --outFileNameMatrix, --outFileSortedRegions, --perGroup, --plotFileFormat, --plotType, --refPointLabel, --regionsLabel/-z, --samplesLabel, --silhouette, --sortRegions, --sortUsing, --sortUsingSamples, --startLabel, --verbose, --version, --whatToShow, --xAxisLabel/-x, --yAxisLabel/-y, --yMax, --yMin, --zMax/-max, --zMin/-min"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "title"
              },
              {
                "input": "dpi"
              },
              {
                "input": "colors"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "plot-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "plot"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "colors-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "colors"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --colorMap.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "colors"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "plot",
            "label": "Draw a heatmap of region scores",
            "doc": "Draw one heatmap of binned regions with the labels and groups from the native matrix. Open heatmap.png to inspect the axes and sample labels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "title"
              },
              {
                "input": "dpi"
              },
              {
                "input": "colors"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Draw one heatmap of binned regions with the labels and groups from the native matrix. Open heatmap.png to inspect the axes and sample labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "scale-regions.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "heatmap.png"
                  }
                ]
              },
              {
                "key": "styled",
                "doc": "Save a titled 100 dpi figure using the selected display settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "scale-regions.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Region signal"
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "titled-heatmap.png"
                  },
                  {
                    "ref": {
                      "input": "colors"
                    },
                    "value": [
                      "viridis"
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "plot_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The figure is written to the named plot file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for plotting diagnostics and warnings.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "plot_file",
            "label": "Signal figure",
            "doc": "Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotHeatmap-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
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
      "id": "#matrix-profile",
      "class": "CommandLineTool",
      "label": "Plot average signal profiles",
      "doc": "Draw profiles aggregating the signal in successive bins over the regions in each group.",
      "baseCommand": [
        "taf-deeptools",
        "plotProfile"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use scale-regions.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "plot",
          "label": "Signal figure",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use profile.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "title",
          "label": "Figure title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--plotTitle",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Print a title above the generated image.\nValue: One text argument which may contain spaces.\nIf omitted: Leave the title empty.\nConditions: The title is a display label and does not change matrix values.\nExample: Use Region signal.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotTitle",
            "short": "-T"
          }
        },
        {
          "id": "dpi",
          "label": "Figure resolution",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set the saved image resolution.\nValue: A positive number of dots per inch.\nIf omitted: Use 200 dpi.\nConditions: For PNG this affects pixel dimensions and file size.\nExample: Use 100 dpi for the smaller example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        },
        {
          "id": "statistic",
          "label": "Profile statistic",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mean",
                "median",
                "min",
                "max",
                "std",
                "sum"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--averageType"
          },
          "doc": "Purpose: Select the aggregation applied to each bin across regions.\nValue: Choose mean, median, min, max, std or sum.\nIf omitted: Use the mean.\nConditions: This changes the profile curve without changing the input matrix.\nExample: Use median for the alternate profile.",
          "taffish:cli": {
            "origin": "local",
            "long": "--averageType"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The figure is written to the named plot file.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for plotting diagnostics and warnings.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "plot_file",
          "label": "Signal figure",
          "doc": "Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.plot)"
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
          "doc": "The figure is written to the named plot file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for plotting diagnostics and warnings."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --clusterUsingSamples, --colors, --endLabel, --hclust, --help/-h, --kmeans, --labelRotation, --legendLocation, --numPlotsPerRow, --outFileNameData, --outFileSortedRegions, --perGroup, --plotFileFormat, --plotHeight, --plotType, --plotWidth, --refPointLabel, --regionsLabel/-z, --samplesLabel, --silhouette, --startLabel, --verbose, --version, --yAxisLabel/-y, --yMax, --yMin"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json"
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
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "title"
              },
              {
                "input": "dpi"
              },
              {
                "input": "statistic"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "plot-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "plot"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "plot",
            "label": "Plot average signal profiles",
            "doc": "Draw profiles aggregating the signal in successive bins over the regions in each group. Open profile.png to inspect the axes and sample labels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              },
              {
                "input": "title"
              },
              {
                "input": "dpi"
              },
              {
                "input": "statistic"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "plot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Draw profiles aggregating the signal in successive bins over the regions in each group. Open profile.png to inspect the axes and sample labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "scale-regions.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "profile.png"
                  }
                ]
              },
              {
                "key": "styled",
                "doc": "Save a titled 100 dpi figure using the selected display settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "scale-regions.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Region signal"
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "plot"
                    },
                    "value": "titled-profile.png"
                  },
                  {
                    "ref": {
                      "input": "statistic"
                    },
                    "value": "median"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "plot_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The figure is written to the named plot file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for plotting diagnostics and warnings.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
            ]
          },
          {
            "key": "plot_file",
            "label": "Signal figure",
            "doc": "Read the saved figure to compare the labeled samples and region groups. The PNG example can be opened independently of deepTools.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotProfile-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/tracks-03/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/signal-options-01/result.json"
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
      "id": "#matrix-op-info",
      "class": "CommandLineTool",
      "label": "Inspect group and sample labels",
      "doc": "Read the group names and then the sample names in stored order.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "info"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the group names and then the sample names in stored order.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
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
          "doc": "Read the group names and then the sample names in stored order."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--info-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "operate",
            "label": "Inspect group and sample labels",
            "doc": "Read the group names and then the sample names in stored order. The example lists group genes and samples first and second on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              }
            ],
            "common": [
              {
                "input": "matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the group names and then the sample names in stored order. The example lists group genes and samples first and second on stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labelled.gz"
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--info-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the group names and then the sample names in stored order.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--info-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--info-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-relabel",
      "class": "CommandLineTool",
      "label": "Rename groups or samples",
      "doc": "Assign replacement labels while preserving the region rows and score columns.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "relabel"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Assign replacement labels while preserving the region rows and score columns.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use renamed.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "groups",
          "label": "New group labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--groupLabels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Set the replacement names for this matrix dimension.\nValue: An ordered list of names, one argument per name.\nIf omitted: Retain the existing labels.\nConditions: Supply one new name per existing label in this dimension.\nExample: Supply tiles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--groupLabels"
          }
        },
        {
          "id": "samples",
          "label": "New sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--sampleLabels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Set the replacement names for this matrix dimension.\nValue: An ordered list of names, one argument per name.\nIf omitted: Retain the existing labels.\nConditions: Supply one new name per existing label in this dimension.\nExample: Supply alpha followed by beta.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampleLabels"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Assign replacement labels while preserving the region rows and score columns.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "groups-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "groups"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --groupLabels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "groups"
              }
            }
          },
          {
            "key": "samples-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "samples"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --sampleLabels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Rename groups or samples",
            "doc": "Assign replacement labels while preserving the region rows and score columns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Assign replacement labels while preserving the region rows and score columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labelled.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "renamed.gz"
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      "tiles"
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": [
                      "alpha",
                      "beta"
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Assign replacement labels while preserving the region rows and score columns.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--relabel-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-subset",
      "class": "CommandLineTool",
      "label": "Select or reorder samples and groups",
      "doc": "Select existing labels in the order the output should use.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "subset"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use renamed.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select existing labels in the order the output should use.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use switched.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "groups",
          "label": "Groups to keep",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--groups",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Set the selection for this matrix dimension.\nValue: An ordered list of names, one argument per name.\nIf omitted: Include all existing labels in this dimension.\nConditions: Read the current names with computeMatrixOperations info. The order supplied controls the output order.\nExample: Supply tiles.",
          "taffish:cli": {
            "origin": "local",
            "long": "--groups"
          }
        },
        {
          "id": "samples",
          "label": "Samples to keep",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--samples",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Set the selection for this matrix dimension.\nValue: An ordered list of names, one argument per name.\nIf omitted: Include all existing labels in this dimension.\nConditions: Read the current names with computeMatrixOperations info. The order supplied controls the output order.\nExample: Supply beta followed by alpha.",
          "taffish:cli": {
            "origin": "local",
            "long": "--samples"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Select existing labels in the order the output should use.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "groups-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "groups"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --groups.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "groups"
              }
            }
          },
          {
            "key": "samples-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "samples"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --samples.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "samples"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Select or reorder samples and groups",
            "doc": "Select existing labels in the order the output should use.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "groups"
              },
              {
                "input": "samples"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select existing labels in the order the output should use.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "renamed.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "switched.gz"
                  },
                  {
                    "ref": {
                      "input": "groups"
                    },
                    "value": [
                      "tiles"
                    ]
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": [
                      "beta",
                      "alpha"
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Select existing labels in the order the output should use.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--subset-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-filterstrand",
      "class": "CommandLineTool",
      "label": "Select rows by strand",
      "doc": "Retain rows carrying the chosen strand in the original region metadata.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "filterStrand"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use mixed.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain rows carrying the chosen strand in the original region metadata.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use minus.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "strand",
          "label": "Strand of rows to retain",
          "type": "string",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--strand",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Compare the strand in each matrix region with the requested character.\nValue: Use +, -, or . for forward, reverse, or unstranded region records.\nIf omitted: Supply one strand.\nConditions: The matrix must retain row strands. The mixed example has one reverse-strand row.\nExample: Use - to keep region_b.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strand",
            "short": "-s"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Retain rows carrying the chosen strand in the original region metadata.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "strand"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "known-strand",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "strand"
                  },
                  "value": "+"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "strand"
                  },
                  "value": "-"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "strand"
                  },
                  "value": "."
                }
              ]
            },
            "doc": "Choose +, - or . for the strand.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Select rows by strand",
            "doc": "Retain rows carrying the chosen strand in the original region metadata.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "strand"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "strand"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retain rows carrying the chosen strand in the original region metadata.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "mixed.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "minus.gz"
                  },
                  {
                    "ref": {
                      "input": "strand"
                    },
                    "value": "-"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Retain rows carrying the chosen strand in the original region metadata.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterStrand-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-filtervalues",
      "class": "CommandLineTool",
      "label": "Inspect the release's value-filter behavior",
      "doc": "The documented operation drops rows with values outside the supplied limits. In this release the bounded call fails before writing the matrix.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "filterValues"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Requested matrix destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the intended output of the value filter.\nValue: A job-relative filename in a writable directory.\nIf omitted: The native command requires a destination.\nConditions: In the tested image the valid bounded example exits 1, before creating this file.\nExample: Use threshold.gz for the diagnostic example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "minimum",
          "label": "Minimum cell value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--min"
          },
          "doc": "Purpose: Exclude a row if any score lies below this limit.\nValue: A numeric matrix score.\nIf omitted: Apply no minimum threshold.\nConditions: The fixed image raises an exception when a bound is supplied. The threshold is still a valid native argument.\nExample: Use 0.0 in the bounded example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min"
          }
        },
        {
          "id": "maximum",
          "label": "Maximum cell value",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--max"
          },
          "doc": "Purpose: Exclude a row if any score lies above this limit.\nValue: A numeric matrix score.\nIf omitted: Apply no maximum threshold.\nConditions: The fixed image raises an exception when a bound is supplied. The threshold is still a valid native argument.\nExample: Use 1.0 in the bounded example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "With the fixed ARM64 image, valid limits 0 and 1 raise AttributeError because the installed NumPy lacks np.warnings. Read capture.stderr and the native exit status. No filtered matrix was produced.",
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "With the fixed ARM64 image, valid limits 0 and 1 raise AttributeError because the installed NumPy lacks np.warnings. Read capture.stderr and the native exit status. No filtered matrix was produced."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
        ],
        "missingOutputs": [
          "The requested matrix is absent when the release raises the documented error."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout"
        },
        {
          "kind": "execution",
          "result": "fail",
          "date": "2026-11-30",
          "scope": [
            "The valid bounded call exited 1 in this released environment and produced no filtered matrix."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/observed/jobs/range-filter/stderr"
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
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Inspect the release's value-filter behavior",
            "doc": "The documented operation drops rows with values outside the supplied limits. In this release the bounded call fails before writing the matrix.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "minimum"
              },
              {
                "input": "maximum"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The documented operation drops rows with values outside the supplied limits. In this release the bounded call fails before writing the matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labelled.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "threshold.gz"
                  },
                  {
                    "ref": {
                      "input": "minimum"
                    },
                    "value": 0.0
                  },
                  {
                    "ref": {
                      "input": "maximum"
                    },
                    "value": 1.0
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "failure"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "With the fixed ARM64 image, valid limits 0 and 1 raise AttributeError because the installed NumPy lacks np.warnings. Read capture.stderr and the native exit status. No filtered matrix was produced.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "failure",
            "label": "Native failure",
            "doc": "Read the NumPy AttributeError and status 1. The bounded example leaves no result matrix.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--filterValues-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-rbind",
      "class": "CommandLineTool",
      "label": "Combine matrices along rows",
      "doc": "Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "rbind"
      ],
      "inputs": [
        {
          "id": "matrices",
          "label": "Ordered deepTools matrices",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One or more gzip-compressed deepTools matrices in argument order.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz followed by labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use stacked.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "matrices-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "matrices"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --matrixFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Combine matrices along rows",
            "doc": "Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrices"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "labelled.gz"
                      },
                      {
                        "class": "File",
                        "location": "labelled.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "stacked.gz"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Append regions from succeeding matrices in input order. The release example duplicates all three regions and produces six rows.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--rbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-cbind",
      "class": "CommandLineTool",
      "label": "Combine matrices along columns",
      "doc": "Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "cbind"
      ],
      "inputs": [
        {
          "id": "matrices",
          "label": "Ordered deepTools matrices",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One or more gzip-compressed deepTools matrices in argument order.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use first.gz followed by second.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use joined.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "matrices-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "matrices"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --matrixFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Combine matrices along columns",
            "doc": "Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "matrices"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrices"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "first.gz"
                      },
                      {
                        "class": "File",
                        "location": "second.gz"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "joined.gz"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Append sample columns. Prepare matching region rows and compatible groups. Unequal row counts failed in the release fixture.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--cbind-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-sort",
      "class": "CommandLineTool",
      "label": "Reorder matrix rows using region files",
      "doc": "Follow the names and order of the supplied region files. This fixture uses named six-column BED.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "sort"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        },
        {
          "id": "output",
          "label": "Transformed deepTools matrix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outFileName",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Follow the names and order of the supplied region files. This fixture uses named six-column BED.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use sorted.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileName",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--regionsFileName",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Set row order using named regions in the requested sequence.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply reverse.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regionsFileName",
            "short": "-R"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Transformed deepTools matrix",
          "doc": "Follow the names and order of the supplied region files. This fixture uses named six-column BED.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Read the resulting matrix from the chosen filename when the command succeeds."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --transcriptID, --transcript_id_designator, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "regions"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --regionsFileName.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "operate",
            "label": "Reorder matrix rows using region files",
            "doc": "Follow the names and order of the supplied region files. This fixture uses named six-column BED.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "regions"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "output"
              },
              {
                "input": "regions"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Follow the names and order of the supplied region files. This fixture uses named six-column BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labelled.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "sorted.gz"
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "reverse.bed"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the resulting matrix from the chosen filename when the command succeeds.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Transformed deepTools matrix",
            "doc": "Follow the names and order of the supplied region files. This fixture uses named six-column BED.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--sort-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#matrix-op-datarange",
      "class": "CommandLineTool",
      "label": "Read the distribution of stored scores",
      "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample.",
      "baseCommand": [
        "taf-deeptools",
        "computeMatrixOperations",
        "dataRange"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "deepTools matrix",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--matrixFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the coordinate rows, group boundaries, sample labels and numeric scores made by computeMatrix.\nValue: One gzip-compressed deepTools matrix.\nIf omitted: Supply the matrix input for this task.\nConditions: Pass the native matrix with its metadata header. A plain TSV or a summary NPZ has a different layout.\nExample: Use labelled.gz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--matrixFile",
            "short": "-m"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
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
          "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--dataRange-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json"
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
                "input": "matrix"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "operate",
            "label": "Read the distribution of stored scores",
            "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample. Read the two rows on stdout. The example medians are 0.5 and 0.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              }
            ],
            "common": [
              {
                "input": "matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample. Read the two rows on stdout. The example medians are 0.5 and 0.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "labelled.gz"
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--dataRange-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the minimum, maximum, median, and 10th and 90th percentiles for each sample.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--dataRange-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for unknown labels, incompatible input matrices or region-matching diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeMatrixOperations--dataRange-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/matrix-ops-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#correlation",
      "class": "CommandLineTool",
      "label": "Compare samples by correlation",
      "doc": "Calculate a Pearson or Spearman correlation matrix from a multi-sample summary. Choose a heatmap or pairwise scatter plot.",
      "baseCommand": [
        "taf-deeptools",
        "plotCorrelation"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "Multi-sample NPZ summary",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--corData",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the numeric array and ordered sample labels from a multiBamSummary or multiBigwigSummary archive.\nValue: One NPZ summary of intervals by sample.\nIf omitted: Supply the summary file.\nConditions: The comparison needs at least two suitable sample columns. A computeMatrix .gz file has a different format.\nExample: Use bam-bins.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--corData",
            "short": "-in"
          }
        },
        {
          "id": "method",
          "label": "Correlation coefficient",
          "type": {
            "type": "enum",
            "symbols": [
              "pearson",
              "spearman"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--corMethod"
          },
          "doc": "Purpose: Select the statistic calculated between pairs of sample columns.\nValue: pearson uses the values. spearman uses their ranks.\nIf omitted: Choose a method.\nConditions: Constant columns cannot yield an informative correlation coefficient.\nExample: Use pearson for a linear association.",
          "taffish:cli": {
            "origin": "local",
            "long": "--corMethod",
            "short": "-c"
          }
        },
        {
          "id": "style",
          "label": "Plot style",
          "type": {
            "type": "enum",
            "symbols": [
              "heatmap",
              "scatterplot"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--whatToPlot"
          },
          "doc": "Purpose: Choose how the pairwise comparisons are drawn.\nValue: heatmap displays the sample correlation matrix. scatterplot shows the pairwise input values.\nIf omitted: Choose a style even when requesting only the numeric table.\nConditions: This field is required by the release parser.\nExample: Use heatmap for the Pearson matrix.",
          "taffish:cli": {
            "origin": "local",
            "long": "--whatToPlot",
            "short": "-p"
          }
        },
        {
          "id": "figure",
          "label": "Correlation plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Saved plot for the selected visual comparison.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use correlation.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "table",
          "label": "Correlation coefficients",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--outFileCorMatrix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the labeled square matrix. Its off-diagonal is 0.6667 for Pearson or 0.6587 for Spearman on the fixture.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use correlations.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileCorMatrix"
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
          "doc": "Read the named correlation table or plot.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Look on stderr for invalid or constant sample data.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "figure_file",
          "label": "Correlation plot",
          "doc": "Saved plot for the selected visual comparison.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "correlation.png"
          }
        },
        {
          "id": "table_file",
          "label": "Correlation coefficients",
          "doc": "Read the labeled square matrix. Its off-diagonal is 0.6667 for Pearson or 0.6587 for Spearman on the fixture.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "correlations.tsv"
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
          "doc": "Read the named correlation table or plot."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Look on stderr for invalid or constant sample data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --colorMap, --labels/-l, --log1p, --plotFileFormat, --plotHeight, --plotNumbers, --plotTitle/-T, --plotWidth, --removeOutliers, --skipZeros, --version, --xRange, --yRange, --zMax/-max, --zMin/-min, -h/--help"
        ],
        "missingOutputs": [
          "The optional Correlation plot is collected at correlation.png. Read a different requested path in the job directory.",
          "The optional Correlation coefficients is collected at correlations.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "method"
              },
              {
                "input": "style"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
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
            "doc": "Give a nonempty destination name for --outFileCorMatrix.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
            }
          },
          {
            "key": "select-output",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "figure"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "table"
                  }
                }
              ]
            },
            "doc": "Request at least one output for this command.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "correlate",
            "label": "Calculate and display sample associations",
            "doc": "Read the labeled coefficients and check their sample order against the input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "method"
              },
              {
                "input": "style"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "method"
              },
              {
                "input": "style"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the labeled coefficients and check their sample order against the input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "bam-bins.npz"
                    }
                  },
                  {
                    "ref": {
                      "input": "method"
                    },
                    "value": "pearson"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "heatmap"
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "correlation.png"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "correlations.tsv"
                  }
                ]
              },
              {
                "key": "ranks",
                "doc": "Draw a scatterplot and read the rank correlations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "bam-bins.npz"
                    }
                  },
                  {
                    "ref": {
                      "input": "method"
                    },
                    "value": "spearman"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "scatterplot"
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "correlation.png"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "correlations.tsv"
                  }
                ]
              },
              {
                "key": "table-only",
                "doc": "Save only the coefficient table, specifying the required plot style.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "bam-bins.npz"
                    }
                  },
                  {
                    "ref": {
                      "input": "method"
                    },
                    "value": "pearson"
                  },
                  {
                    "ref": {
                      "input": "style"
                    },
                    "value": "heatmap"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "correlations.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "figure_file",
              "table_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the named correlation table or plot.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Look on stderr for invalid or constant sample data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "figure_file",
            "label": "Correlation plot",
            "doc": "Saved plot for the selected visual comparison.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "table_file",
            "label": "Correlation coefficients",
            "doc": "Read the labeled square matrix. Its off-diagonal is 0.6667 for Pearson or 0.6587 for Spearman on the fixture.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotCorrelation-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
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
      "id": "#pca",
      "class": "CommandLineTool",
      "label": "Summarize sample variation by principal components",
      "doc": "Use a multi-sample NPZ to compute principal components. Choose a plot, component table, or both.",
      "baseCommand": [
        "taf-deeptools",
        "plotPCA"
      ],
      "inputs": [
        {
          "id": "matrix",
          "label": "Multi-sample NPZ summary",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--corData",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the numeric array and ordered sample labels from a multiBamSummary or multiBigwigSummary archive.\nValue: One NPZ summary of intervals by sample.\nIf omitted: Supply the summary file.\nConditions: The comparison needs at least two suitable sample columns. A computeMatrix .gz file has a different format.\nExample: Use bam-bins.npz.",
          "taffish:cli": {
            "origin": "local",
            "long": "--corData",
            "short": "-in"
          }
        },
        {
          "id": "top",
          "label": "Number of high-variance rows",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--ntop"
          },
          "doc": "Purpose: Number of high-variance rows for the selected analysis.\nValue: A nonnegative row count. Zero uses all rows.\nIf omitted: Use 1000 of the most variable rows.\nConditions: With transpose, rows of zero variance are excluded even when this is zero.\nExample: Use 0 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ntop"
          }
        },
        {
          "id": "figure",
          "label": "PCA plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 15,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the plotted first and second components and the sample labels.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use pca.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "table",
          "label": "Component data",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--outFileNameData",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read one row per component, sample coefficients and the last Eigenvalue column. The example eigenvalues are approximately 15 and 3.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use pca.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outFileNameData"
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
          "doc": "Read the selected result files.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Read diagnostics about column variances or invalid principal components.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "figure_file",
          "label": "PCA plot",
          "doc": "Read the plotted first and second components and the sample labels.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "pca.png"
          }
        },
        {
          "id": "table_file",
          "label": "Component data",
          "doc": "Read one row per component, sample coefficients and the last Eigenvalue column. The example eigenvalues are approximately 15 and 3.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "pca.tsv"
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
          "doc": "Read the selected result files."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read diagnostics about column variances or invalid principal components."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --PCs, --colors, --labels/-l, --log2, --markers, --plotFileFormat, --plotHeight, --plotTitle/-T, --plotWidth, --rowCenter, --transpose, --version, -h/--help"
        ],
        "missingOutputs": [
          "The optional PCA plot is collected at pca.png. Read a different requested path in the job directory.",
          "The optional Component data is collected at pca.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "matrix"
              },
              {
                "input": "top"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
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
            "doc": "Give a nonempty destination name for --outFileNameData.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
            }
          },
          {
            "key": "select-output",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "figure"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "table"
                  }
                }
              ]
            },
            "doc": "Request at least one output for this command.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "components",
            "label": "Calculate principal components",
            "doc": "Use every row in the synthetic summary. The native default plots components 1 and 2.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "matrix"
              },
              {
                "input": "top"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ],
            "common": [
              {
                "input": "matrix"
              },
              {
                "input": "top"
              },
              {
                "input": "figure"
              },
              {
                "input": "table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use every row in the synthetic summary. The native default plots components 1 and 2.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "bam-bins.npz"
                    }
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "pca.png"
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "pca.tsv"
                  }
                ]
              },
              {
                "key": "table-only",
                "doc": "Return component values without a plot.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "matrix"
                    },
                    "value": {
                      "class": "File",
                      "location": "bam-bins.npz"
                    }
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "pca.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "figure_file",
              "table_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the selected result files.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read diagnostics about column variances or invalid principal components.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "figure_file",
            "label": "PCA plot",
            "doc": "Read the plotted first and second components and the sample labels.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "table_file",
            "label": "Component data",
            "doc": "Read one row per component, sample coefficients and the last Eigenvalue column. The example eigenvalues are approximately 15 and 3.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotPCA-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "table"
              }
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
      "id": "#fingerprint",
      "class": "CommandLineTool",
      "label": "Compare cumulative signal distributions",
      "doc": "Sample binned BAM coverage and compare the cumulative distributions. Choose a plot, bin data, or quality metrics.",
      "baseCommand": [
        "taf-deeptools",
        "plotFingerprint"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "bin_size",
          "label": "Window width in bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--binSize"
          },
          "doc": "Purpose: Choose the width of consecutive bins on the reference.\nValue: A positive number of base pairs.\nIf omitted: Use 500 bases per bin.\nConditions: Keep the window size comparable when comparing multiple results.\nExample: Use 10 bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--binSize",
            "short": "-bs"
          }
        },
        {
          "id": "samples",
          "label": "Number of sampled bins",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--numberOfSamples"
          },
          "doc": "Purpose: Number of sampled bins for the selected analysis.\nValue: A positive count of windows.\nIf omitted: Use 500000 sampled bins.\nConditions: Choose a window and sample count appropriate to the reference size.\nExample: Use 100 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--numberOfSamples",
            "short": "-n"
          }
        },
        {
          "id": "figure",
          "label": "Fingerprint plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read each sample's cumulative signal curve.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fingerprint.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Binned signal values",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Rows give sampled bins and columns give samples in order. The 10 bp test bins contain the sum of per-base depths.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fingerprint.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "metrics",
          "label": "Fingerprint metrics",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "--outQualityMetrics",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read the AUC, X-intercept, elbow point and comparison to the synthetic distribution for each sample.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use fingerprint-metrics.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outQualityMetrics"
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
          "doc": "Use the requested files for the cumulative curves and statistics.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check diagnostics for insufficient coverage or incompatible files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "figure_file",
          "label": "Fingerprint plot",
          "doc": "Read each sample's cumulative signal curve.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "fingerprint.png"
          }
        },
        {
          "id": "raw_file",
          "label": "Binned signal values",
          "doc": "Rows give sampled bins and columns give samples in order. The 10 bp test bins contain the sum of per-base depths.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "fingerprint.tsv"
          }
        },
        {
          "id": "metrics_file",
          "label": "Fingerprint metrics",
          "doc": "Read the AUC, X-intercept, elbow point and comparison to the synthetic distribution for each sample.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "fingerprint-metrics.tsv"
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
          "doc": "Use the requested files for the cumulative curves and statistics."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check diagnostics for insufficient coverage or incompatible files."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --JSDsample, --blackListFileName/-bl, --centerReads, --extendReads/-e, --help/-h, --ignoreDuplicates, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numberOfProcessors/-p, --plotFileFormat, --plotTitle/-T, --region/-r, --samFlagExclude, --samFlagInclude, --skipZeros, --smartLabels, --verbose/-v, --version"
        ],
        "missingOutputs": [
          "The optional Fingerprint plot is collected at fingerprint.png. Read a different requested path in the job directory.",
          "The optional Binned signal values is collected at fingerprint.tsv. Read a different requested path in the job directory.",
          "The optional Fingerprint metrics is collected at fingerprint-metrics.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "samples"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              },
              {
                "input": "metrics"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "metrics-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "metrics"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outQualityMetrics.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "metrics"
              }
            }
          },
          {
            "key": "select-output",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "figure"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "raw"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "metrics"
                  }
                }
              ]
            },
            "doc": "Request at least one output for this command.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "fingerprint",
            "label": "Compare the two binned signal distributions",
            "doc": "Read per-bin values and compare them with the plotted cumulative curves.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "samples"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              },
              {
                "input": "metrics"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "labels"
              },
              {
                "input": "bin_size"
              },
              {
                "input": "samples"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read per-bin values and compare them with the plotted cumulative curves.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "fingerprint.png"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "fingerprint.tsv"
                  }
                ]
              },
              {
                "key": "metrics",
                "doc": "Write only the labeled quality metrics for the same samples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "bin_size"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "metrics"
                    },
                    "value": "fingerprint-metrics.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "figure_file",
              "raw_file",
              "metrics_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Use the requested files for the cumulative curves and statistics.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check diagnostics for insufficient coverage or incompatible files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "figure_file",
            "label": "Fingerprint plot",
            "doc": "Read each sample's cumulative signal curve.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "raw_file",
            "label": "Binned signal values",
            "doc": "Rows give sampled bins and columns give samples in order. The 10 bp test bins contain the sum of per-base depths.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "metrics_file",
            "label": "Fingerprint metrics",
            "doc": "Read the AUC, X-intercept, elbow point and comparison to the synthetic distribution for each sample.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotFingerprint-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "metrics"
              }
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
      "id": "#enrichment",
      "class": "CommandLineTool",
      "label": "Measure alignments overlapping annotated regions",
      "doc": "Count alignments that overlap named feature sets. Report the percentage of alignment records overlapping a feature.",
      "baseCommand": [
        "taf-deeptools",
        "plotEnrichment"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "regions",
          "label": "Region files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--BED",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read features whose overlap with alignments will be counted.\nValue: One or more BED or supported GTF files. Each path is one argument.\nIf omitted: Supply the region files for this mode.\nConditions: Coordinates must match the inputs. Use a six-column BED with name, score and strand to retain names in deepTools matrices.\nExample: Supply regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--BED"
          }
        },
        {
          "id": "labels",
          "label": "Sample labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--labels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the samples in the output in the same order as the input files.\nValue: One text argument per sample. A label can contain spaces.\nIf omitted: Use the native labels derived from the filenames.\nConditions: Supply exactly one label per input sample when assigning names.\nExample: Use first followed by second for two input samples.",
          "taffish:cli": {
            "origin": "local",
            "long": "--labels"
          }
        },
        {
          "id": "region_labels",
          "label": "BED set labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--regionLabels",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Name the BED datasets for the per-feature output.\nValue: One label per BED dataset in input order.\nIf omitted: Use labels derived from the annotations.\nConditions: This field describes the BED-file use case. GTF feature labels can also depend on the annotation's attributes.\nExample: Use windows for regions.bed.",
          "taffish:cli": {
            "origin": "local",
            "long": "--regionLabels"
          }
        },
        {
          "id": "figure",
          "label": "Enrichment plot",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--plotFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Plot the overlap percentages for the sample and feature labels.\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use enrichment.png.",
          "taffish:cli": {
            "origin": "local",
            "long": "--plotFile",
            "short": "-o"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "raw",
          "label": "Enrichment counts",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--outRawCounts",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read featureReadCount, totalReadCount and percent. Both samples have 6 of 8 alignments in the fixture's windows (75%).\nValue: One job-relative output filename in a writable directory.\nIf omitted: This extra output is not requested.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use enrichment.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outRawCounts"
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
          "doc": "Read the per-feature count table or plot.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Inspect diagnostics for annotation parsing, label count and coordinate errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "figure_file",
          "label": "Enrichment plot",
          "doc": "Plot the overlap percentages for the sample and feature labels.",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "enrichment.png"
          }
        },
        {
          "id": "raw_file",
          "label": "Enrichment counts",
          "doc": "Read featureReadCount, totalReadCount and percent. Both samples have 6 of 8 alignments in the fixture's windows (75%).",
          "type": [
            "null",
            "File"
          ],
          "outputBinding": {
            "glob": "enrichment.tsv"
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
          "doc": "Read the per-feature count table or plot."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics for annotation parsing, label count and coordinate errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --Offset, --alpha, --attributeKey, --blackListFileName/-bl, --centerReads, --colors, --extendReads/-e, --ignoreDuplicates, --keepExons, --maxFragmentLength, --minFragmentLength, --minMappingQuality, --numPlotsPerRow, --numberOfProcessors/-p, --perSample, --plotFileFormat, --plotHeight, --plotTitle/-T, --plotWidth, --region/-r, --samFlagExclude, --samFlagInclude, --smartLabels, --variableScales, --verbose/-v, --version, -h/--help"
        ],
        "missingOutputs": [
          "The optional Enrichment plot is collected at enrichment.png. Read a different requested path in the job directory.",
          "The optional Enrichment counts is collected at enrichment.tsv. Read a different requested path in the job directory."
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "region_labels"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --bamfiles.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "regions-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "regions"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --BED.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --labels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "label-count",
            "severity": "error",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "alignments"
                },
                {
                  "input": "labels"
                }
              ]
            },
            "doc": "Supply exactly one label per input sample when assigning names.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "labels"
              }
            }
          },
          {
            "key": "region_labels-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "region_labels"
              },
              "min": 1
            },
            "doc": "Supply at least one value when using --regionLabels.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "region_labels"
              }
            }
          },
          {
            "key": "figure-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "figure"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --plotFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "raw-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "raw"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --outRawCounts.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
            }
          },
          {
            "key": "select-output",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "figure"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "raw"
                  }
                }
              ]
            },
            "doc": "Request at least one output for this command.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "overlap",
            "label": "Calculate read overlap by labeled feature",
            "doc": "Count overlapping alignment records for the three supplied intervals and inspect the denominator in the TSV.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "region_labels"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "regions"
              },
              {
                "input": "labels"
              },
              {
                "input": "region_labels"
              },
              {
                "input": "figure"
              },
              {
                "input": "raw"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Count overlapping alignment records for the three supplied intervals and inspect the denominator in the TSV.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "regions"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "regions.bed"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "first",
                      "second"
                    ]
                  },
                  {
                    "ref": {
                      "input": "region_labels"
                    },
                    "value": [
                      "windows"
                    ]
                  },
                  {
                    "ref": {
                      "input": "figure"
                    },
                    "value": "enrichment.png"
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": "enrichment.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "figure_file",
              "raw_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the per-feature count table or plot.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics for annotation parsing, label count and coordinate errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "figure_file",
            "label": "Enrichment plot",
            "doc": "Plot the overlap percentages for the sample and feature labels.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "figure"
              }
            }
          },
          {
            "key": "raw_file",
            "label": "Enrichment counts",
            "doc": "Read featureReadCount, totalReadCount and percent. Both samples have 6 of 8 alignments in the fixture's windows (75%).",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/plotEnrichment-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "raw"
              }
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
      "id": "#scale-factors",
      "class": "CommandLineTool",
      "label": "Estimate scale factors from a pair of BAMs",
      "doc": "Estimate sample scaling factors using signal extraction scaling (SES) and read-count summaries on exactly two samples.",
      "baseCommand": [
        "taf-deeptools",
        "estimateScaleFactor"
      ],
      "inputs": [
        {
          "id": "alignments",
          "label": "Indexed alignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfiles",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One or more coordinate-sorted BAM files in sample order.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Supply sample1.bam and sample2.bam in that order.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfiles",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "width",
          "label": "Window length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--sampleWindowLength"
          },
          "doc": "Purpose: Window length for the selected analysis.\nValue: A positive integer in bases.\nIf omitted: Use 1000 bases.\nConditions: With little coverage, narrow bins can yield a zero median and no factors.\nExample: Use 100 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampleWindowLength",
            "short": "-l"
          }
        },
        {
          "id": "samples",
          "label": "Number of sampled windows",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--numberOfSamples"
          },
          "doc": "Purpose: Number of sampled windows for the selected analysis.\nValue: A positive integer counting windows.\nIf omitted: Request 100000 samples.\nConditions: Read sites_sampled to check the actual count.\nExample: Use 10 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--numberOfSamples",
            "short": "-n"
          }
        },
        {
          "id": "threads",
          "label": "Worker count",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--numberOfProcessors",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the number of workers for the estimator.\nValue: A positive integer as text, max, or max/2.\nIf omitted: Use max/2.\nConditions: For the tiny example one worker is sufficient.\nExample: Use 1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--numberOfProcessors",
            "short": "-p"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the labeled size_factors, size_factors_SES, size_factors_based_on_mapped_reads and sites_sampled records on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "A sample with zero median sampled coverage can terminate the estimate. The fixture's 10 bp windows reproduced this diagnostic.",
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
          "doc": "Read the labeled size_factors, size_factors_SES, size_factors_based_on_mapped_reads and sites_sampled records on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A sample with zero median sampled coverage can terminate the estimate. The fixture's 10 bp windows reproduced this diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --ignoreForNormalization/-ignore, --normalizationLength/-nl, --skipZeros, --verbose/-v, --version, -h/--help"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateScaleFactor-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignments"
              },
              {
                "input": "width"
              },
              {
                "input": "samples"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "alignments-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "alignments"
              },
              "min": 2,
              "max": 2
            },
            "doc": "Supply exactly the two BAM files whose scale factors will be compared.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateScaleFactor-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "estimate",
            "label": "Estimate scaling for the two samples",
            "doc": "Sample ten 100 bp windows. Equal total mapped read counts yield mapped-read factors of 1 and 1. Read SES separately.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignments"
              },
              {
                "input": "width"
              },
              {
                "input": "samples"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "alignments"
              },
              {
                "input": "width"
              },
              {
                "input": "samples"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Sample ten 100 bp windows. Equal total mapped read counts yield mapped-read factors of 1 and 1. Read SES separately.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignments"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "sample1.bam"
                      },
                      {
                        "class": "File",
                        "location": "sample2.bam"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "width"
                    },
                    "value": 100
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": "1"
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
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateScaleFactor-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the labeled size_factors, size_factors_SES, size_factors_based_on_mapped_reads and sites_sampled records on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateScaleFactor-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A sample with zero median sampled coverage can terminate the estimate. The fixture's 10 bp windows reproduced this diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/estimateScaleFactor-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#gc-frequencies",
      "class": "CommandLineTool",
      "label": "Calculate a GC frequency table",
      "doc": "Compare counts of sampled aligned fragments with genomic windows grouped by the number of GC bases in a fragment.",
      "baseCommand": [
        "taf-deeptools",
        "computeGCBias"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfile",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "reference",
          "label": "twoBit reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference bases in each sampled interval.\nValue: One UCSC twoBit reference file.\nIf omitted: Supply the reference.\nConditions: The reference must match the BAM coordinate assembly and chromosome lengths.\nExample: Use coordinate-reference.2bit for the synthetic chr1 of length 1000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome",
            "short": "-g"
          }
        },
        {
          "id": "effective_size",
          "label": "Effective mappable reference size",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--effectiveGenomeSize"
          },
          "doc": "Purpose: Effective mappable reference size for the selected analysis.\nValue: A positive integer number of mappable bases.\nIf omitted: Supply the effective size.\nConditions: Use the effective size of the reference and mask associated with this BAM.\nExample: Use 1000 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--effectiveGenomeSize"
          }
        },
        {
          "id": "length",
          "label": "Fragment length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--fragmentLength"
          },
          "doc": "Purpose: Fragment length for the selected analysis.\nValue: A positive length in bases.\nIf omitted: For paired data the release estimates fragment length from the BAM.\nConditions: The example uses a short explicit fragment length on the coordinate fixture.\nExample: Use 50 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fragmentLength",
            "short": "-l"
          }
        },
        {
          "id": "samples",
          "label": "Size of the GC sampling set",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--sampleSize"
          },
          "doc": "Purpose: Size of the GC sampling set for the selected analysis.\nValue: A positive count of sampling points.\nIf omitted: Request 50000000 sample points.\nConditions: Sparse inputs can yield no fragments at the sampled positions.\nExample: Use 500 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sampleSize"
          }
        },
        {
          "id": "output",
          "label": "GC frequencies",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--GCbiasFrequenciesFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Whitespace-delimited rows contain the observed fragment count, expected background count and normalized ratio. With fragment length 50, the table has 51 rows for GC-base counts 0 through 50.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use frequencies.tsv.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GCbiasFrequenciesFile",
            "short": "-o"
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
          "doc": "Progress can be printed on stdout. Read the requested file for the result.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "GC frequencies",
          "doc": "Whitespace-delimited rows contain the observed fragment count, expected background count and normalized ratio. With fragment length 50, the table has 51 rows for GC-base counts 0 through 50.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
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
          "doc": "Progress can be printed on stdout. Read the requested file for the result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --biasPlot, --blackListFileName/-bl, --extraSampling, --help/-h, --numberOfProcessors/-p, --plotFileFormat, --region/-r, --regionSize, --verbose/-v, --version"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "length"
              },
              {
                "input": "samples"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --GCbiasFrequenciesFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "frequencies",
            "label": "Calculate a GC frequency table",
            "doc": "Compare counts of sampled aligned fragments with genomic windows grouped by the number of GC bases in a fragment. Supply the matching twoBit and preserve the resulting table for correctGCBias.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "length"
              },
              {
                "input": "samples"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "length"
              },
              {
                "input": "samples"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare counts of sampled aligned fragments with genomic windows grouped by the number of GC bases in a fragment. Supply the matching twoBit and preserve the resulting table for correctGCBias.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "coordinate-reference.2bit"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "samples"
                    },
                    "value": 500
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "frequencies.tsv"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress can be printed on stdout. Read the requested file for the result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "GC frequencies",
            "doc": "Whitespace-delimited rows contain the observed fragment count, expected background count and normalized ratio. With fragment length 50, the table has 51 rows for GC-base counts 0 through 50.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/computeGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
      "id": "#gc-correction",
      "class": "CommandLineTool",
      "label": "Apply a GC frequency table to an alignment sample",
      "doc": "Read a deepTools three-column GC frequency table and the reference used to compute it. The output suffix selects corrected alignments or a numeric signal track.",
      "baseCommand": [
        "taf-deeptools",
        "correctGCBias"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Indexed alignment sample1",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--bamfile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read mapped alignment records for this calculation.\nValue: One coordinate-sorted BAM file.\nIf omitted: Supply the indexed alignment input.\nConditions: Supply a coordinate-sorted BAM and a compatible BAI or CSI index alongside it. The released examples use sample1.bam.bai and sample2.bam.bai. All files used together must describe compatible chromosome names and lengths.\nExample: Use sample1.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bamfile",
            "short": "-b"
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
            },
            {
              "pattern": "^.csi",
              "required": false
            }
          ]
        },
        {
          "id": "reference",
          "label": "twoBit reference",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the reference bases in each sampled interval.\nValue: One UCSC twoBit reference file.\nIf omitted: Supply the reference.\nConditions: The reference must match the BAM coordinate assembly and chromosome lengths.\nExample: Use coordinate-reference.2bit for the synthetic chr1 of length 1000.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome",
            "short": "-g"
          }
        },
        {
          "id": "effective_size",
          "label": "Effective mappable reference size",
          "type": "int",
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--effectiveGenomeSize"
          },
          "doc": "Purpose: Effective mappable reference size for the selected analysis.\nValue: A positive integer number of mappable bases.\nIf omitted: Supply the effective size.\nConditions: Use the effective size of the reference and mask associated with this BAM.\nExample: Use 1000 for the release example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--effectiveGenomeSize"
          }
        },
        {
          "id": "frequencies",
          "label": "Previously computed GC frequencies",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--GCbiasFrequenciesFile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the native frequency table produced for this sample and reference.\nValue: One plain text file with three numeric columns.\nIf omitted: Supply the frequency table.\nConditions: Keep the sample, fragment length and reference consistent with the computation that generated it.\nExample: Use frequencies.tsv from the frequency example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--GCbiasFrequenciesFile",
            "short": "-freq"
          }
        },
        {
          "id": "output",
          "label": "Corrected BAM or signal",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "--correctedFile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose a .bam filename for corrected reads, .bw for bigWig or .bg for bedGraph. A successful BAM output also has a .bai index. Track values are aggregated into bins.\nValue: One job-relative output filename in a writable directory.\nIf omitted: Supply this destination for the selected task.\nConditions: Choose a fresh path distinct from the inputs and other results. The program can overwrite an existing file.\nExample: Use corrected.bam.",
          "taffish:cli": {
            "origin": "local",
            "long": "--correctedFile",
            "short": "-o"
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
          "doc": "Progress can be printed on stdout. Read the requested file for the result.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Diagnostic log",
          "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "output_file",
          "label": "Corrected BAM or signal",
          "doc": "Choose a .bam filename for corrected reads, .bw for bigWig or .bg for bedGraph. A successful BAM output also has a .bai index. Track values are aggregated into bins.",
          "type": "File",
          "outputBinding": {
            "glob": "$(inputs.output)"
          },
          "secondaryFiles": [
            {
              "pattern": ".bai",
              "required": false
            }
          ]
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "All named tasks here take named files, directories or no data. Leave stdin unused."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Progress can be printed on stdout. Read the requested file for the result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "Other published switches can be used from the corresponding native command. This form covers the stated data tasks. --binSize/-bs, --help/-h, --numberOfProcessors/-p, --region/-r, --verbose/-v, --version"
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
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The release-owned command was run offline on the documented small fixture. Inspect the referenced output for this command."
          ],
          "evidence": "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json"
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
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "output"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "output-name",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "Give a nonempty destination name for --correctedFile.",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "correct",
            "label": "Apply a GC frequency table to an alignment sample",
            "doc": "Read a deepTools three-column GC frequency table and the reference used to compute it. The output suffix selects corrected alignments or a numeric signal track. Use the .bam destination to retrieve alignments and check its index.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "output"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "reference"
              },
              {
                "input": "effective_size"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a deepTools three-column GC frequency table and the reference used to compute it. The output suffix selects corrected alignments or a numeric signal track. Use the .bam destination to retrieve alignments and check its index.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "coordinate-reference.2bit"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": {
                      "class": "File",
                      "location": "frequencies.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "corrected.bam"
                  }
                ]
              },
              {
                "key": "bigwig",
                "doc": "Return binned corrected signal in bigWig format.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "coordinate-reference.2bit"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": {
                      "class": "File",
                      "location": "frequencies.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "corrected.bw"
                  }
                ]
              },
              {
                "key": "bedgraph",
                "doc": "Return corrected intervals and their values as text.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "alignment"
                    },
                    "value": {
                      "class": "File",
                      "location": "sample1.bam"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "coordinate-reference.2bit"
                    }
                  },
                  {
                    "ref": {
                      "input": "effective_size"
                    },
                    "value": 1000
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": {
                      "class": "File",
                      "location": "frequencies.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "corrected.bg"
                  }
                ]
              }
            ],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics",
              "output_file"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress can be printed on stdout. Read the requested file for the result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check diagnostics and exit status for sampling, chromosome names or file format errors.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "output_file",
            "label": "Corrected BAM or signal",
            "doc": "Choose a .bam filename for corrected reads, .bw for bigWig or .bg for bedGraph. A successful BAM output also has a .bai index. Track values are aggregated into bins.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/release-02/observed/queries/correctGCBias-help/stdout",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/qc-content-01/result.json",
              "../../../../../../logs/bio/tools/deeptools/3.5.6-r1/rev-1/source/package/src/main.taf"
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
