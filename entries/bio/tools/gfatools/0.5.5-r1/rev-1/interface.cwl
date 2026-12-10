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
  "taffish:entryBasis": "The release owns gfatools and paf2gfa. The fixed dispatcher has eleven gfatools subcommands including gt, ed and version. The helper converts PAF to a graph. The wrapper accepts -- before an explicit executable.",
  "taffish:app": {
    "repository": "https://github.com/taffish/gfatools",
    "name": "gfatools",
    "version": "0.5.5-r1",
    "command": "taf-gfatools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a graph task",
      "doc": "Read the tagged package guide and select an executable, graph operation or input form.",
      "baseCommand": [
        "taf-gfatools",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read package usage and wrapper controls on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for launcher errors. This host query needs no data.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Read package usage and wrapper controls on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for launcher errors. This host query needs no data."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#preview",
            "#menu",
            "#version",
            "#paf-usage",
            "#view",
            "#view-stdin",
            "#stat",
            "#stat-stdin",
            "#gfa2fa",
            "#gfa2fa-stdin",
            "#gfa2bed",
            "#gfa2bed-stdin",
            "#blacklist",
            "#blacklist-stdin",
            "#bubble",
            "#bubble-stdin",
            "#gt",
            "#gt-stdin",
            "#asm",
            "#asm-stdin",
            "#sql",
            "#sql-stdin",
            "#ed",
            "#ed-stdin",
            "#paf2gfa",
            "#paf2gfa-stdin",
            "#view-name-file",
            "#asm-ordered",
            "#paf-deep",
            "#paf-reads-stdin"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a graph task",
            "doc": "Read the tagged package guide and select an executable, graph operation or input form.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read package usage and wrapper controls on stdout. Inspect stderr for launcher errors. This host query needs no data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read package usage and wrapper controls on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for launcher errors. This host query needs no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the TAFFISH package",
      "doc": "Read the full TAFFISH packaging identity.",
      "baseCommand": [
        "taf-gfatools",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The host prints the package version 0.5.5-r1 on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for launcher errors. This host query needs no data.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "The host prints the package version 0.5.5-r1 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for launcher errors. This host query needs no data."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Identify the TAFFISH package",
            "doc": "Read the full TAFFISH packaging identity.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The host prints the package version 0.5.5-r1 on stdout. Inspect stderr for launcher errors. This host query needs no data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The host prints the package version 0.5.5-r1 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for launcher errors. This host query needs no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview a graph statistics command",
      "doc": "Inspect the backend invocation for a named graph without running an analysis.",
      "baseCommand": [
        "taf-gfatools",
        "--compile",
        "gfatools",
        "stat",
        "branch.gfa"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the image and the native gfatools stat arguments in the printed shell program.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for launcher errors. This host query needs no data.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the image and the native gfatools stat arguments in the printed shell program."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for launcher errors. This host query needs no data."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Preview a graph statistics command",
            "doc": "Inspect the backend invocation for a named graph without running an analysis.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/result.json"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the image and the native gfatools stat arguments in the printed shell program. Inspect stderr for launcher errors. This host query needs no data.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the image and the native gfatools stat arguments in the printed shell program.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for launcher errors. This host query needs no data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/wrapper-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#menu",
      "class": "CommandLineTool",
      "label": "Read the gfatools menu",
      "doc": "Read the native menu of graph commands. The tagged dispatcher also implements gt and ed.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native menu leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Read the menu on stderr. The program exits 1, which a CWL runner reports as failed.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "The native menu leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the menu on stderr. The program exits 1, which a CWL runner reports as failed."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Read the gfatools menu",
            "doc": "Read the native menu of graph commands. The tagged dispatcher also implements gt and ed.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/menu/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The native menu leaves stdout empty. Read the menu on stderr. The program exits 1, which a CWL runner reports as failed.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native menu leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/menu/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the menu on stderr. The program exits 1, which a CWL runner reports as failed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/menu/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#version",
      "class": "CommandLineTool",
      "label": "Read the native version identifiers",
      "doc": "Read the source header and executable version macros.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read gfa.h: 0.5-r235-dirty and gfatools: 0.4-r214-dirty on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "The native query exits zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Read gfa.h: 0.5-r235-dirty and gfatools: 0.4-r214-dirty on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The native query exits zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Read the native version identifiers",
            "doc": "Read the source header and executable version macros.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read gfa.h: 0.5-r235-dirty and gfatools: 0.4-r214-dirty on stdout. The native query exits zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read gfa.h: 0.5-r235-dirty and gfatools: 0.4-r214-dirty on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The native query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#paf-usage",
      "class": "CommandLineTool",
      "label": "Read overlap converter usage",
      "doc": "Display the usage of the packaged PAF conversion executable.",
      "baseCommand": [
        "taf-gfatools",
        "paf2gfa"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native stdout is empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "The helper prints usage on stderr and exits 1. A CWL runner reports a failed process.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Native stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The helper prints usage on stderr and exits 1. A CWL runner reports a failed process."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams.",
        "noParameters": true
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md"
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
            "key": "read",
            "label": "Read overlap converter usage",
            "doc": "Display the usage of the packaged PAF conversion executable.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "This query requires no input data."
            },
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Native stdout is empty. The helper prints usage on stderr and exits 1. A CWL runner reports a failed process.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": []
              }
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native stdout is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The helper prints usage on stderr and exits 1. A CWL runner reports a failed process.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#view",
      "class": "CommandLineTool",
      "label": "Select or rewrite a graph",
      "doc": "Print the graph, remove redundant edges, or select vertices by name or by a stable coordinate interval.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "view"
      ],
      "inputs": [
        {
          "id": "names",
          "label": "Segment names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract vertices by segment name.\nValue: A comma-delimited list of exact segment IDs.\nIf omitted: Keep the entire graph unless a region or name file is selected.\nConditions: Use this list alone or with a subset radius or deletion. Segment IDs are case-sensitive.\nExample: alt,mid",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Stable sequence interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract segments near an rGFA reference interval.\nValue: Stable sequence name with a one-based closed range.\nIf omitted: Use the whole graph or the requested segment list.\nConditions: Requires matching stable coordinates. An absent range can succeed with empty stdout. The native command rejects a name list together with a region.\nExample: ref:5-6",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "radius",
          "label": "Neighborhood radius",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Expand from selected vertices by graph steps.\nValue: Integer number of steps.\nIf omitted: Use zero steps.\nConditions: Used when extracting a subset. Deletion ignores the radius.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "delete",
          "label": "Delete selected segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d"
          },
          "doc": "Purpose: Remove matched segments and print the remainder.\nValue: A switch.\nIf omitted: Extract the selected subgraph.\nConditions: Applies to name or region selection. With no selection the graph is unchanged.\nExample: Enable for alt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "deduplicate",
          "label": "Remove multiple edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-M"
          },
          "doc": "Purpose: Resolve duplicate edges before subsetting.\nValue: A switch.\nIf omitted: Keep the reader's normal edge representation.\nConditions: Acts before name or coordinate selection.\nExample: Enable on duplicates.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          }
        },
        {
          "id": "omit_sequences",
          "label": "Suppress segment bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-S"
          },
          "doc": "Purpose: Print an asterisk in the segment sequence column.\nValue: A switch.\nIf omitted: Print stored segment bases when available.\nConditions: Retains segment length tags and links.\nExample: Enable to inspect topology.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbosity",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-v"
          },
          "doc": "Purpose: Set the native diagnostic level.\nValue: An integer level.\nIf omitted: Use level 2.\nConditions: Changes stderr. An ordered assembly pipeline can change this level between operations.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "names"
              },
              {
                "input": "region"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "names-or-region",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "names"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "region"
                    }
                  }
                ]
              }
            },
            "doc": "The native view command rejects a region together with a name selector.",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "whole",
            "label": "Inspect the graph",
            "doc": "Print the four-segment graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "names"
              },
              {
                "input": "region"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the four-segment graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "view-gzip",
                "doc": "Read the gzip form of the same graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa.gz"
                    }
                  }
                ]
              },
              {
                "key": "view-file-space",
                "doc": "Keep a graph basename with spaces as one argument. cwltool may require relaxed path checks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch with space.gfa"
                    }
                  }
                ]
              },
              {
                "key": "view-no-sequence",
                "doc": "Retain lengths while hiding bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "omit_sequences"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "view-multi",
                "doc": "Remove duplicate arcs and request more diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "duplicates.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "deduplicate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbosity"
                    },
                    "value": 3
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-whole",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "names",
            "label": "Select by segment names",
            "doc": "Extract both internal alternatives by name.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "names"
              },
              {
                "input": "region"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "names"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Extract both internal alternatives by name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": "alt,mid"
                  }
                ]
              },
              {
                "key": "view-neighbors",
                "doc": "Include a one-step neighborhood around alt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": "alt"
                  },
                  {
                    "ref": {
                      "input": "radius"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "view-delete",
                "doc": "Delete alt. Its neighbors are retained even when a radius is present.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "names"
                    },
                    "value": "alt"
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "radius"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-names",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "names"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "region",
            "label": "Select by reference interval",
            "doc": "Extract the bubble overlapping the one-based interval.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "region"
              },
              {
                "input": "names"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "region"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Extract the bubble overlapping the one-based interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "ref:5-6"
                  }
                ]
              },
              {
                "key": "view-region-delete",
                "doc": "Delete the vertices selected by the region.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "ref:5-6"
                  },
                  {
                    "ref": {
                      "input": "delete"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "view-region-missing",
                "doc": "Inspect a successful empty result for an absent stable name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "absent:1-1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-region",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "region"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#view-stdin",
      "class": "CommandLineTool",
      "label": "Select or rewrite a graph from stdin",
      "doc": "Print the graph, remove redundant edges, or select vertices by name or by a stable coordinate interval.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "view",
        "-"
      ],
      "inputs": [
        {
          "id": "names",
          "label": "Segment names",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract vertices by segment name.\nValue: A comma-delimited list of exact segment IDs.\nIf omitted: Keep the entire graph unless a region or name file is selected.\nConditions: Use this list alone or with a subset radius or deletion. Segment IDs are case-sensitive.\nExample: alt,mid",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Stable sequence interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-R",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Extract segments near an rGFA reference interval.\nValue: Stable sequence name with a one-based closed range.\nIf omitted: Use the whole graph or the requested segment list.\nConditions: Requires matching stable coordinates. An absent range can succeed with empty stdout. The native command rejects a name list together with a region.\nExample: ref:5-6",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "radius",
          "label": "Neighborhood radius",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Expand from selected vertices by graph steps.\nValue: Integer number of steps.\nIf omitted: Use zero steps.\nConditions: Used when extracting a subset. Deletion ignores the radius.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "delete",
          "label": "Delete selected segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d"
          },
          "doc": "Purpose: Remove matched segments and print the remainder.\nValue: A switch.\nIf omitted: Extract the selected subgraph.\nConditions: Applies to name or region selection. With no selection the graph is unchanged.\nExample: Enable for alt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "deduplicate",
          "label": "Remove multiple edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-M"
          },
          "doc": "Purpose: Resolve duplicate edges before subsetting.\nValue: A switch.\nIf omitted: Keep the reader's normal edge representation.\nConditions: Acts before name or coordinate selection.\nExample: Enable on duplicates.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          }
        },
        {
          "id": "omit_sequences",
          "label": "Suppress segment bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-S"
          },
          "doc": "Purpose: Print an asterisk in the segment sequence column.\nValue: A switch.\nIf omitted: Print stored segment bases when available.\nConditions: Retains segment length tags and links.\nExample: Enable to inspect topology.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbosity",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-v"
          },
          "doc": "Purpose: Set the native diagnostic level.\nValue: An integer level.\nIf omitted: Use level 2.\nConditions: Changes stderr. An ordered assembly pipeline can change this level between operations.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "names"
              },
              {
                "input": "region"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "names-or-region",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "names"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "region"
                    }
                  }
                ]
              }
            },
            "doc": "The native view command rejects a region together with a name selector.",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "names"
              },
              {
                "input": "region"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
      "id": "#stat",
      "class": "CommandLineTool",
      "label": "Measure graph size and connectivity",
      "doc": "Summarize a GFA, an rGFA, or unlinked sequence records read from FASTA.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "stat"
      ],
      "inputs": [
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA, rGFA or target FASTA.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "measure",
            "label": "Count segments and links",
            "doc": "Inspect the lengths, ranks and degrees.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the lengths, ranks and degrees.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "stat-plain",
                "doc": "Count links without stable coordinates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.gfa"
                    }
                  }
                ]
              },
              {
                "key": "stat-fasta",
                "doc": "Read isolated target sequences from FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-measure",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#stat-stdin",
      "class": "CommandLineTool",
      "label": "Measure graph size and connectivity from stdin",
      "doc": "Summarize a GFA, an rGFA, or unlinked sequence records read from FASTA.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "stat",
        "-"
      ],
      "inputs": [
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA, rGFA or target FASTA.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA, rGFA or target FASTA."
        },
        "stdout": {
          "role": "data",
          "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA, rGFA or target FASTA."
            },
            "inputs": [
              {
                "input": "stream"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "stat-stdin-gzip",
                "doc": "Read the gzip graph as a finite byte stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa.gz"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Labeled text counts segments, links and oriented arcs separately. It reports rank, length and degree statistics. Averages are conditional on a nonempty denominator.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/stat/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#gfa2fa",
      "class": "CommandLineTool",
      "label": "Export FASTA sequences",
      "doc": "Print a record per segment or reconstruct stable rGFA sequences and restrict them by rank. Supply actual bases for sequence export.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gfa2fa"
      ],
      "inputs": [
        {
          "id": "wrap",
          "label": "FASTA line width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Wrap each emitted sequence.\nValue: Bases per line. A nonpositive width prints the complete record sequence on one line.\nIf omitted: Use 60 bases per line.\nConditions: Applies to per-segment and stable FASTA.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "stable",
          "label": "Stable sequence FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s"
          },
          "doc": "Purpose: Join contiguous pieces sharing stable coordinates.\nValue: A switch.\nIf omitted: Print separate segment records unless a rank filter is selected.\nConditions: Requires rGFA stable sequence and offset tags. GFA without them can yield no records.\nExample: Enable on branch.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "reference_only",
          "label": "Rank zero only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-0"
          },
          "doc": "Purpose: Emit only rank-zero stable sequences.\nValue: A switch that also selects stable FASTA.\nIf omitted: Include rank zero and other ranks unless restricted by the alternate filter.\nConditions: Combining both rank filters yields no FASTA records.\nExample: Enable to obtain ref.",
          "taffish:cli": {
            "origin": "local",
            "short": "-0"
          }
        },
        {
          "id": "alternate_only",
          "label": "Omit rank zero",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-P"
          },
          "doc": "Purpose: Emit stable pieces of nonzero rank.\nValue: A switch that also selects stable FASTA.\nIf omitted: Keep rank-zero records.\nConditions: Nonzero-rank headers can include stable boundaries and oriented reference endpoints.\nExample: Enable to obtain other_0_3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "alternate_only"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "segments",
            "label": "Write segment FASTA",
            "doc": "Print one record per segment.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "alternate_only"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print one record per segment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "fasta-wrap",
                "doc": "Wrap at two bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wrap"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "fasta-nowrap",
                "doc": "Emit one sequence line per record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wrap"
                    },
                    "value": 0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-segments",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "stable",
            "label": "Write stable FASTA",
            "doc": "Join the segment pieces by stable coordinate.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "stable"
              },
              {
                "input": "wrap"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "alternate_only"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "stable"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Join the segment pieces by stable coordinate.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stable"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "stable-plain",
                "doc": "Inspect the empty result from unplaced segments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stable"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stable",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "stable"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "reference",
            "label": "Write rank-zero FASTA",
            "doc": "Print the reconstructed reference sequence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "alternate_only"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "reference_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the reconstructed reference sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_only"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-reference",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "reference_only"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "alternate",
            "label": "Write alternate FASTA",
            "doc": "Print nonzero-rank stable pieces.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "alternate_only"
              },
              {
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "reference_only"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "alternate_only"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print nonzero-rank stable pieces.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alternate_only"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "rank-none",
                "doc": "Select both mutually excluding rank filters and observe an empty FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "alternate_only"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reference_only"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alternate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "alternate_only"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#gfa2fa-stdin",
      "class": "CommandLineTool",
      "label": "Export FASTA sequences from stdin",
      "doc": "Print a record per segment or reconstruct stable rGFA sequences and restrict them by rank. Supply actual bases for sequence export.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gfa2fa",
        "-"
      ],
      "inputs": [
        {
          "id": "wrap",
          "label": "FASTA line width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Wrap each emitted sequence.\nValue: Bases per line. A nonpositive width prints the complete record sequence on one line.\nIf omitted: Use 60 bases per line.\nConditions: Applies to per-segment and stable FASTA.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "stable",
          "label": "Stable sequence FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s"
          },
          "doc": "Purpose: Join contiguous pieces sharing stable coordinates.\nValue: A switch.\nIf omitted: Print separate segment records unless a rank filter is selected.\nConditions: Requires rGFA stable sequence and offset tags. GFA without them can yield no records.\nExample: Enable on branch.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "reference_only",
          "label": "Rank zero only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-0"
          },
          "doc": "Purpose: Emit only rank-zero stable sequences.\nValue: A switch that also selects stable FASTA.\nIf omitted: Include rank zero and other ranks unless restricted by the alternate filter.\nConditions: Combining both rank filters yields no FASTA records.\nExample: Enable to obtain ref.",
          "taffish:cli": {
            "origin": "local",
            "short": "-0"
          }
        },
        {
          "id": "alternate_only",
          "label": "Omit rank zero",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-P"
          },
          "doc": "Purpose: Emit stable pieces of nonzero rank.\nValue: A switch that also selects stable FASTA.\nIf omitted: Keep rank-zero records.\nConditions: Nonzero-rank headers can include stable boundaries and oriented reference endpoints.\nExample: Enable to obtain other_0_3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "alternate_only"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "wrap"
              },
              {
                "input": "stable"
              },
              {
                "input": "reference_only"
              },
              {
                "input": "alternate_only"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "FASTA on stdout. Stable rank-zero records use the stable name. Alternate pieces can include coordinates and oriented endpoint descriptions. An unplaced graph can give an empty stable FASTA.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2fa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#gfa2bed",
      "class": "CommandLineTool",
      "label": "Export stable coordinates",
      "doc": "Map segments or contiguous stable pieces to their rGFA coordinate intervals.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gfa2bed"
      ],
      "inputs": [
        {
          "id": "merge",
          "label": "Merge adjacent intervals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-s"
          },
          "doc": "Purpose: Merge adjacent pieces on each stable sequence.\nValue: A switch.\nIf omitted: Write one four-column row per placed segment.\nConditions: Merged output has nine columns including two endpoint triples.\nExample: Enable on branch.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "merge"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "segments",
            "label": "Locate individual segments",
            "doc": "Inspect the four-column segment intervals.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "merge"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the four-column segment intervals.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "bed-plain",
                "doc": "Inspect zero rows for missing placements.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-segments",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "merged",
            "label": "Locate contiguous stable pieces",
            "doc": "Inspect two pieces and their endpoint triples.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "merge"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "merge"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect two pieces and their endpoint triples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-merged",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "merge"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#gfa2bed-stdin",
      "class": "CommandLineTool",
      "label": "Export stable coordinates from stdin",
      "doc": "Map segments or contiguous stable pieces to their rGFA coordinate intervals.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gfa2bed",
        "-"
      ],
      "inputs": [
        {
          "id": "merge",
          "label": "Merge adjacent intervals",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-s"
          },
          "doc": "Purpose: Merge adjacent pieces on each stable sequence.\nValue: A switch.\nIf omitted: Write one four-column row per placed segment.\nConditions: Merged output has nine columns including two endpoint triples.\nExample: Enable on branch.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "merge"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "merge"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Tab-delimited zero-based, half-open intervals. Default columns are stable name, start, end and segment name. Merged rows add two triples of orientation, stable name and offset, with asterisks for unavailable endpoints. A graph without placement can yield no rows.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gfa2bed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#blacklist",
      "class": "CommandLineTool",
      "label": "Report padded bubble intervals",
      "doc": "Find bubble regions relative to the stable reference. Clip padding to the available stable sequence.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "blacklist"
      ],
      "inputs": [
        {
          "id": "span",
          "label": "Minimum padded span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Expand short bubble intervals around their coordinates.\nValue: A target span in bases.\nIf omitted: Use 100 bases.\nConditions: Each side expands by the rounded-up half difference, then clips to the stable sequence boundaries. Short bubbles are retained.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "both_strands",
          "label": "Include both-strand regions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-b"
          },
          "doc": "Purpose: Include bubbles involving both strands.\nValue: A switch.\nIf omitted: Skip bidirectional bubbles.\nConditions: A graph with stable reference arcs is needed to report intervals.\nExample: Enable to include strand switches.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "span"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "intervals",
            "label": "Report bubble intervals",
            "doc": "Pad the short bubble to the ends of the reference.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "span"
              },
              {
                "input": "both_strands"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pad the short bubble to the ends of the reference.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "blacklist-compact",
                "doc": "Use two bases of target span and allow both-strand bubbles.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "span"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "both_strands"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-intervals",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#blacklist-stdin",
      "class": "CommandLineTool",
      "label": "Report padded bubble intervals from stdin",
      "doc": "Find bubble regions relative to the stable reference. Clip padding to the available stable sequence.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "blacklist",
        "-"
      ],
      "inputs": [
        {
          "id": "span",
          "label": "Minimum padded span",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Expand short bubble intervals around their coordinates.\nValue: A target span in bases.\nIf omitted: Use 100 bases.\nConditions: Each side expands by the rounded-up half difference, then clips to the stable sequence boundaries. Short bubbles are retained.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "both_strands",
          "label": "Include both-strand regions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-b"
          },
          "doc": "Purpose: Include bubbles involving both strands.\nValue: A switch.\nIf omitted: Skip bidirectional bubbles.\nConditions: A graph with stable reference arcs is needed to report intervals.\nExample: Enable to include strand switches.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "span"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "span"
              },
              {
                "input": "both_strands"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Five tab-delimited fields give stable name, zero-based start, exclusive end, segment count and comma-separated segment names.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/blacklist/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#bubble",
      "class": "CommandLineTool",
      "label": "Inspect graph bubbles",
      "doc": "Enumerate stable-reference bubbles using this release's experimental bubble reporter.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "bubble"
      ],
      "inputs": [
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "report",
            "label": "Inspect bubble paths and allele lengths",
            "doc": "Read the two paths and their lengths.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two paths and their lengths.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "bubble-plain",
                "doc": "Inspect an unplaced graph with no reportable bubble.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-report",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#bubble-stdin",
      "class": "CommandLineTool",
      "label": "Inspect graph bubbles from stdin",
      "doc": "Enumerate stable-reference bubbles using this release's experimental bubble reporter.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "bubble",
        "-"
      ],
      "inputs": [
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Fourteen columns give stable name, start, end, segment count, path count, both-strand flag, shortest and longest allele lengths, three reserved -1 columns, segment list and the two allele sequences. An empty allele can be shown as *.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/bubble/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#gt",
      "class": "CommandLineTool",
      "label": "Inspect graph genotype scores",
      "doc": "Read this release's experimental per-bubble calls from floating dc:f depth tags on segments and links. The implementation does not handle translocations.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gt"
      ],
      "inputs": [
        {
          "id": "depth",
          "label": "Nominal minimum depth",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the minimum-depth argument exposed by this native build.\nValue: A real number.\nIf omitted: Pass the native default of 5 internally.\nConditions: This release passes the number to a function that does not use it. Raising it to 1000 produced the same output on the reference fixture.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "paths",
          "label": "Report paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-p"
          },
          "doc": "Purpose: Report oriented boundary vertices and the internal allele walks.\nValue: A switch.\nIf omitted: Print internal allele bases where available.\nConditions: This experimental tabular format uses source and sink names in path mode.\nExample: Enable to inspect >mid and >alt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "depth"
              },
              {
                "input": "paths"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "scores",
            "label": "Read allele sequences and scores",
            "doc": "Read one graph bubble with measured dc tags.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "depth"
              },
              {
                "input": "paths"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one graph bubble with measured dc tags.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "gt-depth",
                "doc": "Compare the high nominal depth threshold against the default.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "depth"
                    },
                    "value": 1000.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-scores",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          },
          {
            "key": "walks",
            "label": "Read oriented allele walks",
            "doc": "Inspect source, sink and the two walks.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "paths"
              },
              {
                "input": "depth"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "paths"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect source, sink and the two walks.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "paths"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-walks",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "paths"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#gt-stdin",
      "class": "CommandLineTool",
      "label": "Inspect graph genotype scores from stdin",
      "doc": "Read this release's experimental per-bubble calls from floating dc:f depth tags on segments and links. The implementation does not handle translocations.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "gt",
        "-"
      ],
      "inputs": [
        {
          "id": "depth",
          "label": "Nominal minimum depth",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-d"
          },
          "doc": "Purpose: Set the minimum-depth argument exposed by this native build.\nValue: A real number.\nIf omitted: Pass the native default of 5 internally.\nConditions: This release passes the number to a function that does not use it. Raising it to 1000 produced the same output on the reference fixture.\nExample: 1000",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "paths",
          "label": "Report paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-p"
          },
          "doc": "Purpose: Report oriented boundary vertices and the internal allele walks.\nValue: A switch.\nIf omitted: Print internal allele bases where available.\nConditions: This experimental tabular format uses source and sink names in path mode.\nExample: Enable to inspect >mid and >alt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "depth"
              },
              {
                "input": "paths"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "depth"
              },
              {
                "input": "paths"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Tabular stdout contains the stable interval, alternate score, reference and heterozygote scores, a genotype and available walk information. Path mode inserts the two oriented boundary vertices and reports internal walks.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/gt/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/gfa-gt.c"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#asm",
      "class": "CommandLineTool",
      "label": "Transform graph topology",
      "doc": "Remove duplicate arcs, then apply the selected transformations in the displayed order. Use the ordered form to change their order or repeat an operation.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "asm"
      ],
      "inputs": [
        {
          "id": "verbosity",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-v"
          },
          "doc": "Purpose: Set the native diagnostic level.\nValue: An integer level.\nIf omitted: Use level 2.\nConditions: Changes stderr. An ordered assembly pipeline can change this level between operations.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "fuzz",
          "label": "Transitive reduction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove transitive arcs using a length tolerance.\nValue: A nonnegative length with optional decimal k, m or g suffix.\nIf omitted: Skip transitive reduction.\nConditions: Assembly operations act in argument order.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "tips",
          "label": "Trim tips",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Cut short tip paths.\nValue: Segment count, optionally followed by comma and maximum tip length.\nIf omitted: Skip tip trimming.\nConditions: Omitting the second component leaves the maximum length unbounded.\nExample: 2,10",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "bubbles",
          "label": "Pop bubbles",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Resolve graph bubbles within a radius.\nValue: Radius, optionally followed by comma and maximum deletions.\nIf omitted: Skip this bubble operation.\nConditions: The second component defaults to an effectively unlimited deletion count.\nExample: 10,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "bubble_tips",
          "label": "Pop bubbles with tips",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pop bubbles while allowing small tips.\nValue: Radius and optional comma-separated maximum deletions.\nIf omitted: Skip this operation.\nConditions: Use the ordered form if the operation must follow another transformation.\nExample: 10,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "short_edges",
          "label": "Cut short overlaps",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove short overlaps relative to the longest overlap.\nValue: Ratio optionally followed by comma and minimum overlap length.\nIf omitted: Skip relative overlap cutting.\nConditions: The length component defaults to zero.\nExample: 0.7,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "topology",
          "label": "Topology-aware overlap cutting",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Cut overlaps considering tip topology.\nValue: Ratio, optionally followed by tip segment count and tip length as comma-separated components.\nIf omitted: Skip topology-aware cutting.\nConditions: Omitted tip limits are three segments and effectively unlimited length.\nExample: 0.5,2,10",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "z_edges",
          "label": "Cut Z edges",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-z",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Run the release's distance-bounded Z-edge cut.\nValue: Minimum distance, optionally followed by comma and maximum distance.\nIf omitted: Skip the Z-edge operation.\nConditions: The maximum defaults to twice the supplied minimum. This option is present in the tagged parser.\nExample: 1,3",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "components",
          "label": "Inspect strongly connected components",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-y"
          },
          "doc": "Purpose: Run the component diagnostic at this point in assembly.\nValue: A switch.\nIf omitted: Skip component diagnostics.\nConditions: The graph remains on stdout. Inspect stderr for component information.\nExample: Enable for an assembly graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "unitigs",
          "label": "Generate unitigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-u"
          },
          "doc": "Purpose: Collapse non-branching graph paths into unitigs.\nValue: A switch.\nIf omitted: Retain the graph at its current vertex granularity.\nConditions: PAF conversion can use read sequences to populate unitig bases. Graph assembly applies each operation in order.\nExample: Enable to inspect unitigs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "verbosity"
              },
              {
                "input": "fuzz"
              },
              {
                "input": "tips"
              },
              {
                "input": "bubbles"
              },
              {
                "input": "bubble_tips"
              },
              {
                "input": "short_edges"
              },
              {
                "input": "topology"
              },
              {
                "input": "z_edges"
              },
              {
                "input": "components"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "transform",
            "label": "Apply graph operations",
            "doc": "Normalize the graph and print it.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "fuzz"
              },
              {
                "input": "tips"
              },
              {
                "input": "bubbles"
              },
              {
                "input": "bubble_tips"
              },
              {
                "input": "short_edges"
              },
              {
                "input": "topology"
              },
              {
                "input": "z_edges"
              },
              {
                "input": "components"
              },
              {
                "input": "unitigs"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Normalize the graph and print it.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "reduce",
                "doc": "Run transitive reduction.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "fuzz"
                    },
                    "value": "2"
                  }
                ]
              },
              {
                "key": "tips",
                "doc": "Trim tips within both limits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tips"
                    },
                    "value": "2,10"
                  }
                ]
              },
              {
                "key": "bubbles",
                "doc": "Pop bubbles within the supplied radius.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bubbles"
                    },
                    "value": "10,2"
                  }
                ]
              },
              {
                "key": "bubbles-tips",
                "doc": "Include small tips.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "bubble_tips"
                    },
                    "value": "10,2"
                  }
                ]
              },
              {
                "key": "short-overlap",
                "doc": "Remove relatively short overlaps.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "short_edges"
                    },
                    "value": "0.7,2"
                  }
                ]
              },
              {
                "key": "topology",
                "doc": "Cut with topology-aware thresholds.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "topology"
                    },
                    "value": "0.5,2,10"
                  }
                ]
              },
              {
                "key": "z-edges",
                "doc": "Run the implemented Z-edge operation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "z_edges"
                    },
                    "value": "1,3"
                  }
                ]
              },
              {
                "key": "scc",
                "doc": "Read component diagnostics and the graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "components"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "asm-verbose",
                "doc": "Apply diagnostic verbosity before tip trimming.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "verbosity"
                    },
                    "value": 3
                  },
                  {
                    "ref": {
                      "input": "tips"
                    },
                    "value": "1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transform",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "unitigs",
            "label": "Generate unitigs",
            "doc": "Write a unitig graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "fuzz"
              },
              {
                "input": "tips"
              },
              {
                "input": "bubbles"
              },
              {
                "input": "bubble_tips"
              },
              {
                "input": "short_edges"
              },
              {
                "input": "topology"
              },
              {
                "input": "z_edges"
              },
              {
                "input": "components"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "unitigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write a unitig graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "unitigs"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "asm-sequence",
                "doc": "Trim tips before generating unitigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tips"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "unitigs"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unitigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "unitigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#asm-stdin",
      "class": "CommandLineTool",
      "label": "Transform graph topology from stdin",
      "doc": "Remove duplicate arcs, then apply the selected transformations in the displayed order. Use the ordered form to change their order or repeat an operation.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "asm",
        "-"
      ],
      "inputs": [
        {
          "id": "verbosity",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-v"
          },
          "doc": "Purpose: Set the native diagnostic level.\nValue: An integer level.\nIf omitted: Use level 2.\nConditions: Changes stderr. An ordered assembly pipeline can change this level between operations.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "fuzz",
          "label": "Transitive reduction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove transitive arcs using a length tolerance.\nValue: A nonnegative length with optional decimal k, m or g suffix.\nIf omitted: Skip transitive reduction.\nConditions: Assembly operations act in argument order.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "tips",
          "label": "Trim tips",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Cut short tip paths.\nValue: Segment count, optionally followed by comma and maximum tip length.\nIf omitted: Skip tip trimming.\nConditions: Omitting the second component leaves the maximum length unbounded.\nExample: 2,10",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "bubbles",
          "label": "Pop bubbles",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-b",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Resolve graph bubbles within a radius.\nValue: Radius, optionally followed by comma and maximum deletions.\nIf omitted: Skip this bubble operation.\nConditions: The second component defaults to an effectively unlimited deletion count.\nExample: 10,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "bubble_tips",
          "label": "Pop bubbles with tips",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-B",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pop bubbles while allowing small tips.\nValue: Radius and optional comma-separated maximum deletions.\nIf omitted: Skip this operation.\nConditions: Use the ordered form if the operation must follow another transformation.\nExample: 10,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "short_edges",
          "label": "Cut short overlaps",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Remove short overlaps relative to the longest overlap.\nValue: Ratio optionally followed by comma and minimum overlap length.\nIf omitted: Skip relative overlap cutting.\nConditions: The length component defaults to zero.\nExample: 0.7,2",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "topology",
          "label": "Topology-aware overlap cutting",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Cut overlaps considering tip topology.\nValue: Ratio, optionally followed by tip segment count and tip length as comma-separated components.\nIf omitted: Skip topology-aware cutting.\nConditions: Omitted tip limits are three segments and effectively unlimited length.\nExample: 0.5,2,10",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "z_edges",
          "label": "Cut Z edges",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-z",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Run the release's distance-bounded Z-edge cut.\nValue: Minimum distance, optionally followed by comma and maximum distance.\nIf omitted: Skip the Z-edge operation.\nConditions: The maximum defaults to twice the supplied minimum. This option is present in the tagged parser.\nExample: 1,3",
          "taffish:cli": {
            "origin": "local",
            "short": "-z"
          }
        },
        {
          "id": "components",
          "label": "Inspect strongly connected components",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-y"
          },
          "doc": "Purpose: Run the component diagnostic at this point in assembly.\nValue: A switch.\nIf omitted: Skip component diagnostics.\nConditions: The graph remains on stdout. Inspect stderr for component information.\nExample: Enable for an assembly graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "unitigs",
          "label": "Generate unitigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-u"
          },
          "doc": "Purpose: Collapse non-branching graph paths into unitigs.\nValue: A switch.\nIf omitted: Retain the graph at its current vertex granularity.\nConditions: PAF conversion can use read sequences to populate unitig bases. Graph assembly applies each operation in order.\nExample: Enable to inspect unitigs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "verbosity"
              },
              {
                "input": "fuzz"
              },
              {
                "input": "tips"
              },
              {
                "input": "bubbles"
              },
              {
                "input": "bubble_tips"
              },
              {
                "input": "short_edges"
              },
              {
                "input": "topology"
              },
              {
                "input": "z_edges"
              },
              {
                "input": "components"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "fuzz"
              },
              {
                "input": "tips"
              },
              {
                "input": "bubbles"
              },
              {
                "input": "bubble_tips"
              },
              {
                "input": "short_edges"
              },
              {
                "input": "topology"
              },
              {
                "input": "z_edges"
              },
              {
                "input": "components"
              },
              {
                "input": "unitigs"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
      "id": "#sql",
      "class": "CommandLineTool",
      "label": "Export a graph as SQL text",
      "doc": "Write the graph schema and data as a script for later inspection or loading.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "sql"
      ],
      "inputs": [
        {
          "id": "include_sequences",
          "label": "Include bases in SQL",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-s"
          },
          "doc": "Purpose: Emit rows for segment sequences in the SQL script.\nValue: A switch.\nIf omitted: Create the schema and graph rows without populating sequence rows.\nConditions: Read the SQL text from stdout. The command writes no database file.\nExample: Enable to populate seq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "include_sequences"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "graph",
            "label": "Write the SQL schema and topology",
            "doc": "Write vertices, arcs and bubble links.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "include_sequences"
              }
            ],
            "common": [
              {
                "input": "graph"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write vertices, arcs and bubble links.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  }
                ]
              },
              {
                "key": "sql-plain",
                "doc": "Export topology from unplaced segments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "plain.gfa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-graph",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "graph"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "sequences",
            "label": "Export stored bases",
            "doc": "Populate the sequence table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "include_sequences"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "include_sequences"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Populate the sequence table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "include_sequences"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sequences",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "include_sequences"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#sql-stdin",
      "class": "CommandLineTool",
      "label": "Export a graph as SQL text from stdin",
      "doc": "Write the graph schema and data as a script for later inspection or loading.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "sql",
        "-"
      ],
      "inputs": [
        {
          "id": "include_sequences",
          "label": "Include bases in SQL",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-s"
          },
          "doc": "Purpose: Emit rows for segment sequences in the SQL script.\nValue: A switch.\nIf omitted: Create the schema and graph rows without populating sequence rows.\nConditions: Read the SQL text from stdout. The command writes no database file.\nExample: Enable to populate seq.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
        },
        "stdout": {
          "role": "data",
          "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "include_sequences"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "include_sequences"
              }
            ],
            "common": [
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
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
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "SQL script on stdout for the segment, sequence, oriented vertex, arc and bubble tables. With sequence export the seq table also contains stored bases. The graph command itself does not run a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/sql/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)"
    },
    {
      "id": "#ed",
      "class": "CommandLineTool",
      "label": "Measure query-to-graph edit distance",
      "doc": "Compare each query against a target GFA or FASTA, optionally reporting a path from a chosen starting segment.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "ed"
      ],
      "inputs": [
        {
          "id": "lag",
          "label": "Maximum wavefront lag",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Limit how far a path may lag behind the furthest wavefront.\nValue: An integer lag. Zero disables the limit.\nIf omitted: Use zero.\nConditions: Applies to graph edit-distance search.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "start",
          "label": "Starting segment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the forward orientation of the named target segment.\nValue: An existing exact segment ID.\nIf omitted: Start from the first segment in its forward orientation.\nConditions: A missing name prints an error and this build still starts at the first segment. Inspect stderr.\nExample: mid",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "trace",
          "label": "Report alignment paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-t"
          },
          "doc": "Purpose: Print the selected oriented graph path with lengths and edit score.\nValue: A switch.\nIf omitted: Print query name and edit distance in two columns.\nConditions: Trace output has ten fields. The last value is the edit score.\nExample: Enable to see >left>mid>right.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA, rGFA or target FASTA.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        },
        {
          "id": "queries",
          "label": "Query sequences",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 110,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare each named query with the target.\nValue: FASTA or FASTQ, plain or gzip. The native program opens this input by filename.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use queries.fa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "lag"
              },
              {
                "input": "start"
              },
              {
                "input": "trace"
              },
              {
                "input": "graph"
              },
              {
                "input": "queries"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "distance",
            "label": "Read one edit distance per query",
            "doc": "Inspect the two-column scores.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "lag"
              },
              {
                "input": "start"
              },
              {
                "input": "trace"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the two-column scores.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa"
                    }
                  }
                ]
              },
              {
                "key": "ed-fasta",
                "doc": "Use FASTA as the target.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "target.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa"
                    }
                  }
                ]
              },
              {
                "key": "ed-gz",
                "doc": "Use a compressed query.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa.gz"
                    }
                  }
                ]
              },
              {
                "key": "ed-start-missing",
                "doc": "Compare the warning and first-segment fallback.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": "missing"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-distance",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "queries"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "path",
            "label": "Trace oriented target paths",
            "doc": "Read a ten-field trace for each query.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "trace"
              },
              {
                "input": "lag"
              },
              {
                "input": "start"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "queries"
              },
              {
                "input": "trace"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a ten-field trace for each query.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "trace"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ed-start",
                "doc": "Start in mid and limit the lag.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "from-mid.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": "mid"
                  },
                  {
                    "ref": {
                      "input": "lag"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "trace"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-path",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "queries"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "trace"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#ed-stdin",
      "class": "CommandLineTool",
      "label": "Measure query-to-graph edit distance from stdin",
      "doc": "Compare each query against a target GFA or FASTA, optionally reporting a path from a chosen starting segment.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "ed",
        "-"
      ],
      "inputs": [
        {
          "id": "lag",
          "label": "Maximum wavefront lag",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: Limit how far a path may lag behind the furthest wavefront.\nValue: An integer lag. Zero disables the limit.\nIf omitted: Use zero.\nConditions: Applies to graph edit-distance search.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "start",
          "label": "Starting segment",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the forward orientation of the named target segment.\nValue: An existing exact segment ID.\nIf omitted: Start from the first segment in its forward orientation.\nConditions: A missing name prints an error and this build still starts at the first segment. Inspect stderr.\nExample: mid",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "trace",
          "label": "Report alignment paths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-t"
          },
          "doc": "Purpose: Print the selected oriented graph path with lengths and edit score.\nValue: A switch.\nIf omitted: Print query name and edit distance in two columns.\nConditions: Trace output has ten fields. The last value is the edit score.\nExample: Enable to see >left>mid>right.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "stream",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA, rGFA or target FASTA.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use branch.gfa."
        },
        {
          "id": "queries",
          "label": "Query sequences",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 110,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Compare each named query with the target.\nValue: FASTA or FASTQ, plain or gzip. The native program opens this input by filename.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use queries.fa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the complete input target. Plain or gzip GFA, rGFA or target FASTA."
        },
        "stdout": {
          "role": "data",
          "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "lag"
              },
              {
                "input": "start"
              },
              {
                "input": "trace"
              },
              {
                "input": "stream"
              },
              {
                "input": "queries"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the complete input target. Plain or gzip GFA, rGFA or target FASTA."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "queries"
              },
              {
                "input": "lag"
              },
              {
                "input": "start"
              },
              {
                "input": "trace"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "queries"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "branch.gfa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "queries"
                    },
                    "value": {
                      "class": "File",
                      "location": "queries.fa"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "queries"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default rows contain query name and edit distance. Trace rows contain name, query length, query start, query end, orientation, oriented target path, path length, target start, target end and edit score.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command line, timing and graph diagnostics. Some messages begin with ERROR even when edit-distance fallback returns zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/ed/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
      "id": "#paf2gfa",
      "class": "CommandLineTool",
      "label": "Convert read overlaps to graph records",
      "doc": "Convert 12-column or richer PAF read overlaps to a string graph or unitigs. Select graph cleaning and read bases as needed.",
      "baseCommand": [
        "taf-gfatools",
        "paf2gfa"
      ],
      "inputs": [
        {
          "id": "overlap",
          "label": "Minimum overlap",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard shorter PAF overlaps before graph construction.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 500 bases.\nConditions: Small inputs can legitimately yield no edges at the default threshold.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "overhang",
          "label": "Maximum overhang",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-h",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit an overlap's unaligned end length.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 100 bases.\nConditions: Here -h takes a number. See the no-argument usage form for help.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "both",
          "label": "PAF contains both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-b"
          },
          "doc": "Purpose: Use the directed PAF records as supplied.\nValue: A switch.\nIf omitted: Generate a reciprocal hit for each input hit.\nConditions: Supply both directions explicitly to retain a symmetric graph, or select the one-way-edge option.\nExample: Enable for both.paf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "one_way",
          "label": "Keep one-direction edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-U"
          },
          "doc": "Purpose: Permit arcs without a reciprocal partner.\nValue: A switch.\nIf omitted: Discard asymmetric edges in the both-directions mode.\nConditions: Useful with -b when only one direction is present.\nExample: Enable together with both directions.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "filter_hits",
          "label": "Filter initial hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-f"
          },
          "doc": "Purpose: Run the preliminary hit filtering stage.\nValue: A switch.\nIf omitted: Skip preliminary filtering.\nConditions: Short or low-coverage inputs may lose all their arcs.\nExample: Enable to inspect the filtered graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "clean",
          "label": "Clean the graph",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-c"
          },
          "doc": "Purpose: Apply one native graph-cleaning stage.\nValue: A switch.\nIf omitted: On the standard form skip cleaning. On the deep-clean form keep the two fixed stages.\nConditions: The deep-clean form supplies two -c flags. Selecting this switch there adds the third stage.\nExample: Enable once on the standard form.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "aggressive",
          "label": "Aggressive cleanup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-a"
          },
          "doc": "Purpose: Apply the release's additional bubble and tip removal after any selected cleaning stages.\nValue: A switch.\nIf omitted: Skip this additional cleanup.\nConditions: This source-supported option is omitted from the terse usage screen and also works when no -c stage is selected.\nExample: Enable to apply the extra cleanup.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "tip_threshold",
          "label": "Tip and bubble threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-n"
          },
          "doc": "Purpose: Set the native cleaning size threshold.\nValue: An integer.\nIf omitted: Use 3.\nConditions: Affects cleanup of tips and small bubbles when those cleaning stages run.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "cut_ratio",
          "label": "Edge cut ratio",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the maximum ratio used in overlap cutting.\nValue: A fraction. Native help recommends 0.5 to 1.\nIf omitted: Use 0.9.\nConditions: Used by later cleaning stages.\nExample: 0.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "unitigs",
          "label": "Generate unitigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-u"
          },
          "doc": "Purpose: Collapse non-branching graph paths into unitigs.\nValue: A switch.\nIf omitted: Retain the graph at its current vertex granularity.\nConditions: PAF conversion can use read sequences to populate unitig bases. Graph assembly applies each operation in order.\nExample: Enable to inspect unitigs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "reads",
          "label": "Read sequences for unitigs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequences of reads named in the PAF.\nValue: A plain or compressed FASTA/FASTQ with matching IDs.\nIf omitted: Unitig sequences are unavailable when bases have not been supplied.\nConditions: Only read when unitigs are requested. The read-stream form takes these bytes on stdin.\nExample: reads.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "paf",
          "label": "Overlap alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the overlap alignments.\nValue: Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use overlaps.paf."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              },
              {
                "input": "paf"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "links",
            "label": "Build overlap links",
            "doc": "Observe zero links at the native 500-base minimum.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "paf"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Observe zero links at the native 500-base minimum.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  }
                ]
              },
              {
                "key": "paf",
                "doc": "Retain the short fixture overlaps.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  }
                ]
              },
              {
                "key": "paf-gzip",
                "doc": "Read compressed overlap alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf.gz"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  }
                ]
              },
              {
                "key": "paf-both",
                "doc": "Use explicitly reciprocal PAF records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "both.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "both"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-forward-only",
                "doc": "Observe the loss of links without reciprocals in both-directions mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "both"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-oneway",
                "doc": "Keep one-direction links in that mode.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "both"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "one_way"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-filter",
                "doc": "Apply the preliminary hit filter.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "filter_hits"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-clean",
                "doc": "Run the first cleanup stage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "clean"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-aggressive",
                "doc": "Apply extra bubble and tip removal independently of -c.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "aggressive"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-links",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "paf"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "unitigs",
            "label": "Generate unitigs from overlaps",
            "doc": "Inspect paths without read bases.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "overlap"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "paf"
              },
              {
                "input": "overlap"
              },
              {
                "input": "unitigs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect paths without read bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "unitigs"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "paf-bases",
                "doc": "Fill unitig bases from the matching read file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "unitigs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "reads"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-unitigs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "paf"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "unitigs"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#paf2gfa-stdin",
      "class": "CommandLineTool",
      "label": "Convert read overlaps to graph records from stdin",
      "doc": "Convert 12-column or richer PAF read overlaps to a string graph or unitigs. Select graph cleaning and read bases as needed.",
      "baseCommand": [
        "taf-gfatools",
        "paf2gfa",
        "-"
      ],
      "inputs": [
        {
          "id": "overlap",
          "label": "Minimum overlap",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard shorter PAF overlaps before graph construction.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 500 bases.\nConditions: Small inputs can legitimately yield no edges at the default threshold.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "overhang",
          "label": "Maximum overhang",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-h",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit an overlap's unaligned end length.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 100 bases.\nConditions: Here -h takes a number. See the no-argument usage form for help.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "both",
          "label": "PAF contains both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-b"
          },
          "doc": "Purpose: Use the directed PAF records as supplied.\nValue: A switch.\nIf omitted: Generate a reciprocal hit for each input hit.\nConditions: Supply both directions explicitly to retain a symmetric graph, or select the one-way-edge option.\nExample: Enable for both.paf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "one_way",
          "label": "Keep one-direction edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-U"
          },
          "doc": "Purpose: Permit arcs without a reciprocal partner.\nValue: A switch.\nIf omitted: Discard asymmetric edges in the both-directions mode.\nConditions: Useful with -b when only one direction is present.\nExample: Enable together with both directions.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "filter_hits",
          "label": "Filter initial hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-f"
          },
          "doc": "Purpose: Run the preliminary hit filtering stage.\nValue: A switch.\nIf omitted: Skip preliminary filtering.\nConditions: Short or low-coverage inputs may lose all their arcs.\nExample: Enable to inspect the filtered graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "clean",
          "label": "Clean the graph",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-c"
          },
          "doc": "Purpose: Apply one native graph-cleaning stage.\nValue: A switch.\nIf omitted: On the standard form skip cleaning. On the deep-clean form keep the two fixed stages.\nConditions: The deep-clean form supplies two -c flags. Selecting this switch there adds the third stage.\nExample: Enable once on the standard form.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "aggressive",
          "label": "Aggressive cleanup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-a"
          },
          "doc": "Purpose: Apply the release's additional bubble and tip removal after any selected cleaning stages.\nValue: A switch.\nIf omitted: Skip this additional cleanup.\nConditions: This source-supported option is omitted from the terse usage screen and also works when no -c stage is selected.\nExample: Enable to apply the extra cleanup.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "tip_threshold",
          "label": "Tip and bubble threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-n"
          },
          "doc": "Purpose: Set the native cleaning size threshold.\nValue: An integer.\nIf omitted: Use 3.\nConditions: Affects cleanup of tips and small bubbles when those cleaning stages run.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "cut_ratio",
          "label": "Edge cut ratio",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the maximum ratio used in overlap cutting.\nValue: A fraction. Native help recommends 0.5 to 1.\nIf omitted: Use 0.9.\nConditions: Used by later cleaning stages.\nExample: 0.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "unitigs",
          "label": "Generate unitigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-u"
          },
          "doc": "Purpose: Collapse non-branching graph paths into unitigs.\nValue: A switch.\nIf omitted: Retain the graph at its current vertex granularity.\nConditions: PAF conversion can use read sequences to populate unitig bases. Graph assembly applies each operation in order.\nExample: Enable to inspect unitigs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "reads",
          "label": "Read sequences for unitigs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequences of reads named in the PAF.\nValue: A plain or compressed FASTA/FASTQ with matching IDs.\nIf omitted: Unitig sequences are unavailable when bases have not been supplied.\nConditions: Only read when unitigs are requested. The read-stream form takes these bytes on stdin.\nExample: reads.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "stream",
          "label": "Overlap alignments",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the overlap alignments.\nValue: Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use overlaps.paf."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the overlap alignments. Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates."
        },
        "stdout": {
          "role": "data",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read from standard input",
            "doc": "Redirect one complete input and inspect the captured result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the overlap alignments. Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "stream"
              },
              {
                "input": "overlap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Redirect one complete input and inspect the captured result.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "overlaps.paf"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stream",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
      "id": "#view-name-file",
      "class": "CommandLineTool",
      "label": "Select graph segments from a file of names",
      "doc": "Print the graph, remove redundant edges, or select vertices by name or by a stable coordinate interval.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "view",
        "-l@/dev/stdin"
      ],
      "inputs": [
        {
          "id": "radius",
          "label": "Neighborhood radius",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-r"
          },
          "doc": "Purpose: Expand from selected vertices by graph steps.\nValue: Integer number of steps.\nIf omitted: Use zero steps.\nConditions: Used when extracting a subset. Deletion ignores the radius.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "delete",
          "label": "Delete selected segments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-d"
          },
          "doc": "Purpose: Remove matched segments and print the remainder.\nValue: A switch.\nIf omitted: Extract the selected subgraph.\nConditions: Applies to name or region selection. With no selection the graph is unchanged.\nExample: Enable for alt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "deduplicate",
          "label": "Remove multiple edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-M"
          },
          "doc": "Purpose: Resolve duplicate edges before subsetting.\nValue: A switch.\nIf omitted: Keep the reader's normal edge representation.\nConditions: Acts before name or coordinate selection.\nExample: Enable on duplicates.gfa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M"
          }
        },
        {
          "id": "omit_sequences",
          "label": "Suppress segment bases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-S"
          },
          "doc": "Purpose: Print an asterisk in the segment sequence column.\nValue: A switch.\nIf omitted: Print stored segment bases when available.\nConditions: Retains segment length tags and links.\nExample: Enable to inspect topology.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "verbosity",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-v"
          },
          "doc": "Purpose: Set the native diagnostic level.\nValue: An integer level.\nIf omitted: Use level 2.\nConditions: Changes stderr. An ordered assembly pipeline can change this level between operations.\nExample: 3",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        },
        {
          "id": "stream",
          "label": "Segment name file",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Read the first token on each line as a segment ID.\nValue: Plain or gzip text with exact names starting in column one. The graph is a separate named file. A basename with spaces is supported.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use names.txt."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the first token on each line as a segment ID. Plain or gzip text with exact names starting in column one. The graph is a separate named file. A basename with spaces is supported."
        },
        "stdout": {
          "role": "data",
          "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              },
              {
                "input": "graph"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "file",
            "label": "Select segments from a name file",
            "doc": "Supply one name per line. Text after whitespace is ignored.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the first token on each line as a segment ID. Plain or gzip text with exact names starting in column one. The graph is a separate named file. A basename with spaces is supported."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "stream"
              },
              {
                "input": "radius"
              },
              {
                "input": "delete"
              },
              {
                "input": "deduplicate"
              },
              {
                "input": "omit_sequences"
              },
              {
                "input": "verbosity"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one name per line. Text after whitespace is ignored.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "names.txt"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt"
                    }
                  }
                ]
              },
              {
                "key": "view-list",
                "doc": "Pass a list whose filename contains spaces.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "names with space.txt"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "names with space.txt"
                    }
                  }
                ]
              },
              {
                "key": "view-list-gzip",
                "doc": "Read gzip-compressed names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "names.txt.gz"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "names.txt.gz"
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
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "GFA text with segment and link records. A subset with no matches can produce an empty stream with exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/view/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
      "id": "#asm-ordered",
      "class": "CommandLineTool",
      "label": "Apply a repeated or reordered assembly pipeline",
      "doc": "Remove duplicate arcs, then apply the selected transformations in the displayed order. Use the ordered form to change their order or repeat an operation.",
      "baseCommand": [
        "taf-gfatools",
        "gfatools",
        "asm"
      ],
      "inputs": [
        {
          "id": "operations",
          "label": "Ordered assembly arguments",
          "type": {
            "type": "array",
            "items": "string"
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Apply native assembly operations in the order supplied, including repeats.\nValue: One argv word per list element. Store each option and its separate value as consecutive elements.\nIf omitted: This advanced form requires at least one operation.\nConditions: Use only documented gfatools asm operations. The input graph is supplied separately after them.\nExample: [\"-t\", \"1\", \"-u\"]"
        },
        {
          "id": "graph",
          "label": "Input graph",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the complete input target.\nValue: Plain or gzip GFA/rGFA. Stable-coordinate tasks require the appropriate SN, SO and SR tags.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use branch.gfa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "operations"
              },
              {
                "input": "graph"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-operations",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "operations"
              },
              "min": 1
            },
            "doc": "Supply at least one native assembly argument for this ordered task.",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "ordered",
            "label": "Specify assembly steps in exact order",
            "doc": "Trim before constructing unitigs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "graph"
              },
              {
                "input": "operations"
              }
            ],
            "common": [
              {
                "input": "graph"
              },
              {
                "input": "operations"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Trim before constructing unitigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "operations"
                    },
                    "value": [
                      "-t",
                      "1",
                      "-u"
                    ]
                  }
                ]
              },
              {
                "key": "asm-reverse",
                "doc": "Construct unitigs before trimming.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "operations"
                    },
                    "value": [
                      "-u",
                      "-t",
                      "1"
                    ]
                  }
                ]
              },
              {
                "key": "asm-repeat",
                "doc": "Apply transitive reduction twice, then generate unitigs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "branch.gfa"
                    }
                  },
                  {
                    "ref": {
                      "input": "operations"
                    },
                    "value": [
                      "-r",
                      "1",
                      "-r",
                      "2",
                      "-u"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ordered",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "operations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "graph"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Transformed GFA on stdout. Inspect segment and link records after the selected operations. Per-operation diagnostics and component reports go to stderr.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the internal version, command, timing, warnings and graph diagnostics. An error status is separate from an empty successful output.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/asm/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#paf-deep",
      "class": "CommandLineTool",
      "label": "Apply two or three PAF cleaning stages",
      "doc": "Convert 12-column or richer PAF read overlaps to a string graph or unitigs. Select graph cleaning and read bases as needed.",
      "baseCommand": [
        "taf-gfatools",
        "paf2gfa",
        "-c",
        "-c"
      ],
      "inputs": [
        {
          "id": "overlap",
          "label": "Minimum overlap",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard shorter PAF overlaps before graph construction.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 500 bases.\nConditions: Small inputs can legitimately yield no edges at the default threshold.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "overhang",
          "label": "Maximum overhang",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-h",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit an overlap's unaligned end length.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 100 bases.\nConditions: Here -h takes a number. See the no-argument usage form for help.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "both",
          "label": "PAF contains both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-b"
          },
          "doc": "Purpose: Use the directed PAF records as supplied.\nValue: A switch.\nIf omitted: Generate a reciprocal hit for each input hit.\nConditions: Supply both directions explicitly to retain a symmetric graph, or select the one-way-edge option.\nExample: Enable for both.paf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "one_way",
          "label": "Keep one-direction edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-U"
          },
          "doc": "Purpose: Permit arcs without a reciprocal partner.\nValue: A switch.\nIf omitted: Discard asymmetric edges in the both-directions mode.\nConditions: Useful with -b when only one direction is present.\nExample: Enable together with both directions.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "filter_hits",
          "label": "Filter initial hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-f"
          },
          "doc": "Purpose: Run the preliminary hit filtering stage.\nValue: A switch.\nIf omitted: Skip preliminary filtering.\nConditions: Short or low-coverage inputs may lose all their arcs.\nExample: Enable to inspect the filtered graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "clean",
          "label": "Clean the graph",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-c"
          },
          "doc": "Purpose: Apply one native graph-cleaning stage.\nValue: A switch.\nIf omitted: On the standard form skip cleaning. On the deep-clean form keep the two fixed stages.\nConditions: The deep-clean form supplies two -c flags. Selecting this switch there adds the third stage.\nExample: Enable once on the standard form.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "aggressive",
          "label": "Aggressive cleanup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-a"
          },
          "doc": "Purpose: Apply the release's additional bubble and tip removal after any selected cleaning stages.\nValue: A switch.\nIf omitted: Skip this additional cleanup.\nConditions: This source-supported option is omitted from the terse usage screen and also works when no -c stage is selected.\nExample: Enable to apply the extra cleanup.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "tip_threshold",
          "label": "Tip and bubble threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-n"
          },
          "doc": "Purpose: Set the native cleaning size threshold.\nValue: An integer.\nIf omitted: Use 3.\nConditions: Affects cleanup of tips and small bubbles when those cleaning stages run.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "cut_ratio",
          "label": "Edge cut ratio",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the maximum ratio used in overlap cutting.\nValue: A fraction. Native help recommends 0.5 to 1.\nIf omitted: Use 0.9.\nConditions: Used by later cleaning stages.\nExample: 0.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "unitigs",
          "label": "Generate unitigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-u"
          },
          "doc": "Purpose: Collapse non-branching graph paths into unitigs.\nValue: A switch.\nIf omitted: Retain the graph at its current vertex granularity.\nConditions: PAF conversion can use read sequences to populate unitig bases. Graph assembly applies each operation in order.\nExample: Enable to inspect unitigs.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "reads",
          "label": "Read sequences for unitigs",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the sequences of reads named in the PAF.\nValue: A plain or compressed FASTA/FASTQ with matching IDs.\nIf omitted: Unitig sequences are unavailable when bases have not been supplied.\nConditions: Only read when unitigs are requested. The read-stream form takes these bytes on stdin.\nExample: reads.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "paf",
          "label": "Overlap alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the overlap alignments.\nValue: Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use overlaps.paf."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave standard input unused for this named-file or query entry."
        },
        "stdout": {
          "role": "data",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              },
              {
                "input": "paf"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "clean",
            "label": "Run two or three cleanup stages",
            "doc": "Run the first two stages with custom cutting and tip limits.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "overlap"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "unitigs"
              },
              {
                "input": "reads"
              }
            ],
            "common": [
              {
                "input": "paf"
              },
              {
                "input": "overlap"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "tip_threshold"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the first two stages with custom cutting and tip limits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "cut_ratio"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "tip_threshold"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "paf-clean3",
                "doc": "Run all three stages and limit overhang.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "clean"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "overhang"
                    },
                    "value": "4"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-clean",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "paf"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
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
      "id": "#paf-reads-stdin",
      "class": "CommandLineTool",
      "label": "Build unitigs from streamed read bases",
      "doc": "Convert 12-column or richer PAF read overlaps to a string graph or unitigs. Select graph cleaning and read bases as needed.",
      "baseCommand": [
        "taf-gfatools",
        "paf2gfa",
        "-u",
        "-i",
        "-"
      ],
      "inputs": [
        {
          "id": "overlap",
          "label": "Minimum overlap",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Discard shorter PAF overlaps before graph construction.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 500 bases.\nConditions: Small inputs can legitimately yield no edges at the default threshold.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "overhang",
          "label": "Maximum overhang",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-h",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit an overlap's unaligned end length.\nValue: A length in bases, optionally using decimal k, m or g units.\nIf omitted: Use 100 bases.\nConditions: Here -h takes a number. See the no-argument usage form for help.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "short": "-h"
          }
        },
        {
          "id": "both",
          "label": "PAF contains both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-b"
          },
          "doc": "Purpose: Use the directed PAF records as supplied.\nValue: A switch.\nIf omitted: Generate a reciprocal hit for each input hit.\nConditions: Supply both directions explicitly to retain a symmetric graph, or select the one-way-edge option.\nExample: Enable for both.paf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-b"
          }
        },
        {
          "id": "one_way",
          "label": "Keep one-direction edges",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-U"
          },
          "doc": "Purpose: Permit arcs without a reciprocal partner.\nValue: A switch.\nIf omitted: Discard asymmetric edges in the both-directions mode.\nConditions: Useful with -b when only one direction is present.\nExample: Enable together with both directions.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "filter_hits",
          "label": "Filter initial hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-f"
          },
          "doc": "Purpose: Run the preliminary hit filtering stage.\nValue: A switch.\nIf omitted: Skip preliminary filtering.\nConditions: Short or low-coverage inputs may lose all their arcs.\nExample: Enable to inspect the filtered graph.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "clean",
          "label": "Clean the graph",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-c"
          },
          "doc": "Purpose: Apply one native graph-cleaning stage.\nValue: A switch.\nIf omitted: On the standard form skip cleaning. On the deep-clean form keep the two fixed stages.\nConditions: The deep-clean form supplies two -c flags. Selecting this switch there adds the third stage.\nExample: Enable once on the standard form.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c"
          }
        },
        {
          "id": "aggressive",
          "label": "Aggressive cleanup",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-a"
          },
          "doc": "Purpose: Apply the release's additional bubble and tip removal after any selected cleaning stages.\nValue: A switch.\nIf omitted: Skip this additional cleanup.\nConditions: This source-supported option is omitted from the terse usage screen and also works when no -c stage is selected.\nExample: Enable to apply the extra cleanup.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a"
          }
        },
        {
          "id": "tip_threshold",
          "label": "Tip and bubble threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-n"
          },
          "doc": "Purpose: Set the native cleaning size threshold.\nValue: An integer.\nIf omitted: Use 3.\nConditions: Affects cleanup of tips and small bubbles when those cleaning stages run.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "cut_ratio",
          "label": "Edge cut ratio",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r"
          },
          "doc": "Purpose: Set the maximum ratio used in overlap cutting.\nValue: A fraction. Native help recommends 0.5 to 1.\nIf omitted: Use 0.9.\nConditions: Used by later cleaning stages.\nExample: 0.8",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "paf",
          "label": "Overlap alignments",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the overlap alignments.\nValue: Plain or compressed PAF overlaps with query and target names, lengths, strand and coordinates.\nIf omitted: This input is required.\nConditions: Select a readable file and preserve its basename for staging.\nExample: Use overlaps.paf."
        },
        {
          "id": "stream",
          "label": "Read sequences on standard input",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Supply read bases for unitigs.\nValue: Plain or gzip FASTA/FASTQ with IDs matching the named PAF. The wrapper feeds these bytes to -i -.\nIf omitted: This input is required.\nConditions: Redirect the complete staged file as finite stdin.\nExample: Use reads.fa."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Standard error",
          "type": "File",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Supply read bases for unitigs. Plain or gzip FASTA/FASTQ with IDs matching the named PAF. The wrapper feeds these bytes to -i -."
        },
        "stdout": {
          "role": "data",
          "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "The fixed program writes its primary result and diagnostics to the two captured streams."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              },
              {
                "input": "paf"
              },
              {
                "input": "stream"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "bases",
            "label": "Supply read bases on stdin",
            "doc": "Build sequence-filled unitigs from a named PAF and streamed reads.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Supply read bases for unitigs. Plain or gzip FASTA/FASTQ with IDs matching the named PAF. The wrapper feeds these bytes to -i -."
            },
            "inputs": [
              {
                "input": "paf"
              },
              {
                "input": "stream"
              },
              {
                "input": "overlap"
              },
              {
                "input": "overhang"
              },
              {
                "input": "both"
              },
              {
                "input": "one_way"
              },
              {
                "input": "filter_hits"
              },
              {
                "input": "clean"
              },
              {
                "input": "aggressive"
              },
              {
                "input": "tip_threshold"
              },
              {
                "input": "cut_ratio"
              }
            ],
            "common": [
              {
                "input": "paf"
              },
              {
                "input": "stream"
              },
              {
                "input": "overlap"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Build sequence-filled unitigs from a named PAF and streamed reads.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "reads.fa"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "paf"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlaps.paf"
                    }
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "reads.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": "1"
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
                      "op": "defined",
                      "ref": {
                        "input": "paf"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
                  "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Default text contains oriented overlap links and overlap tags. Unitig output can include S, A, L and x records. Without read bases a unitig's sequence can be *. Short or filtered inputs can produce an empty graph.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for the packaged helper's internal version, command, timing and hit/arc counts when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/source/upstream/paf2gfa/main.c",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-help-01/paf2gfa/stderr",
              "../../../../../../logs/bio/tools/gfatools/0.5.5-r1/rev-1/native-01/observations.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "Results cover the two streams. Graph topology, sequence content and the existence of target names are runtime conditions."
        }
      },
      "stderr": "capture.stderr",
      "stdin": "$(inputs.stream.path)",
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
