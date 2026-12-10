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
  "taffish:entryBasis": "Ten native GOATOOLS data commands are public in this release. Each has a data form. Six packaged .py launchers are direct executable aliases of the same functions. Help, package identity and evidence-code queries are separate. Known option and data limitations are stated in the affected forms. Use taf-goatools goatools followed by the subcommand.",
  "taffish:app": {
    "repository": "https://github.com/taffish/goatools",
    "name": "goatools",
    "version": "1.6.5-r1",
    "command": "taf-goatools"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a GOATOOLS task",
      "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion.",
      "baseCommand": [
        "taf-goatools",
        "--help"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#upstream-version",
            "#upstream-menu",
            "#command-help",
            "#evidence-codes",
            "#evidence-summary",
            "#compare-go-sets",
            "#fetch-associations",
            "#find-enrichment",
            "#find-enrichment-module",
            "#plot-go-dag",
            "#map-to-slim",
            "#ncbi-gene-modules",
            "#plot-term-lineage",
            "#print-terms",
            "#write-hierarchy",
            "#hierarchy-mark-file",
            "#hierarchy-filter-file",
            "#hierarchy-two-files",
            "#new-sections",
            "#update-sections"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a GOATOOLS task",
            "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion.",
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
            "doc": "Read package help, then select enrichment, ontology mapping or plotting, association retrieval, grouping, hierarchy reporting, or Gene table conversion.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH package version",
      "doc": "Stdout identifies the packaging revision 1.6.5-r1.",
      "baseCommand": [
        "taf-goatools",
        "--version"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout identifies the packaging revision 1.6.5-r1.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout identifies the packaging revision 1.6.5-r1."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the TAFFISH package version",
            "doc": "Stdout identifies the packaging revision 1.6.5-r1.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Stdout identifies the packaging revision 1.6.5-r1.",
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
            "doc": "Stdout identifies the packaging revision 1.6.5-r1.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#upstream-version",
      "class": "CommandLineTool",
      "label": "Read the upstream version",
      "doc": "Stdout gives the installed GOATOOLS version 1.6.5.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "--version"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout gives the installed GOATOOLS version 1.6.5.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout gives the installed GOATOOLS version 1.6.5."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the upstream version",
            "doc": "Stdout gives the installed GOATOOLS version 1.6.5.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Stdout gives the installed GOATOOLS version 1.6.5.",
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
            "doc": "Stdout gives the installed GOATOOLS version 1.6.5.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#upstream-menu",
      "class": "CommandLineTool",
      "label": "Read the public GOATOOLS menu",
      "doc": "List the ten native commands and their purposes on stdout.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "help"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "List the ten native commands and their purposes on stdout.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "List the ten native commands and their purposes on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read the public GOATOOLS menu",
            "doc": "List the ten native commands and their purposes on stdout.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "List the ten native commands and their purposes on stdout.",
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
            "doc": "List the ten native commands and their purposes on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#command-help",
      "class": "CommandLineTool",
      "label": "Read detailed help for a command",
      "doc": "Choose a public command and read the help produced by its installed parser.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "help"
      ],
      "inputs": [
        {
          "id": "command_name",
          "label": "Command to inspect",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "compare_gos",
                "fetch_associations",
                "find_enrichment",
                "go_plot",
                "map_to_slim",
                "ncbi_gene_results_to_python",
                "plot_go_term",
                "prt_terms",
                "wr_hier",
                "wr_sections"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1
          },
          "doc": "Purpose: Choose the native command whose help should be displayed.\nValue: One command token from the listed dispatcher menu.\nIf omitted: Print the top-level menu instead of command-specific help.\nConditions: Each choice names a command installed in the fixed release.\nExample: map_to_slim"
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the chosen command's native help on stdout.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the chosen command's native help on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/main.py"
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
                "input": "command_name"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "command",
            "label": "Show one command's help",
            "doc": "Print the selected native help to stdout.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "command_name"
              }
            ],
            "common": [
              {
                "input": "command_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the selected native help to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "compare_gos"
                  }
                ]
              },
              {
                "key": "fetch_associations",
                "doc": "Read the options for fetch_associations without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "fetch_associations"
                  }
                ]
              },
              {
                "key": "find_enrichment",
                "doc": "Read the options for find_enrichment without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "find_enrichment"
                  }
                ]
              },
              {
                "key": "go_plot",
                "doc": "Read the options for go_plot without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "go_plot"
                  }
                ]
              },
              {
                "key": "map_to_slim",
                "doc": "Read the options for map_to_slim without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "map_to_slim"
                  }
                ]
              },
              {
                "key": "ncbi_gene_results_to_python",
                "doc": "Read the options for ncbi_gene_results_to_python without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "ncbi_gene_results_to_python"
                  }
                ]
              },
              {
                "key": "plot_go_term",
                "doc": "Read the options for plot_go_term without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "plot_go_term"
                  }
                ]
              },
              {
                "key": "prt_terms",
                "doc": "Read the options for prt_terms without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "prt_terms"
                  }
                ]
              },
              {
                "key": "wr_hier",
                "doc": "Read the options for wr_hier without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "wr_hier"
                  }
                ]
              },
              {
                "key": "wr_sections",
                "doc": "Read the options for wr_sections without starting its data task.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "command_name"
                    },
                    "value": "wr_sections"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-command",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "command_name"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/main.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/main.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the chosen command's native help on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/main.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/main.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/result.json"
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
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#evidence-codes",
      "class": "CommandLineTool",
      "label": "Read evidence codes with their descriptions.",
      "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "find_enrichment",
        "--ev_help"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read evidence codes with their descriptions.",
            "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-full/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required.",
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
            "doc": "Read evidence codes with their descriptions. No study, background or annotation files are required.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-full/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-full/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#evidence-summary",
      "class": "CommandLineTool",
      "label": "Read evidence groups and their code abbreviations.",
      "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "find_enrichment",
        "--ev_help_short"
      ],
      "inputs": [],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The query may write diagnostics on error.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The query may write diagnostics on error."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "complete",
        "missingInputs": [],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process.",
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
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read evidence groups and their code abbreviations.",
            "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Run the fixed query without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-short/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required.",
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
            "doc": "Read evidence groups and their code abbreviations. No study, background or annotation files are required.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-short/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The query may write diagnostics on error.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/evidence-short/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query takes no user arguments and returns the two captured streams."
        }
      },
      "stderr": ".goatools.stderr"
    },
    {
      "id": "#compare-go-sets",
      "class": "CommandLineTool",
      "label": "Compare sets of GO identifiers",
      "doc": "Read at least two GO lists against a full ontology and a slim. Membership columns correspond to the input basenames in the supplied order.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "compare_gos"
      ],
      "inputs": [
        {
          "id": "go_sets",
          "label": "GO lists to compare",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Assign a membership column to each set of ontology terms.\nValue: Two or more text files, in column order. Each noncomment line may contain GO identifiers.\nIf omitted: A comparison needs at least two files.\nConditions: At least one set must supply a GO identifier recognized in the ontology. The input basenames label the columns.\nExample: group A.txt followed by group B.txt gives A-only, B-only and shared rows."
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "slims",
          "label": "Grouping slim ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--slims",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose ontology terms to use as grouping headers.\nValue: A local GO slim OBO file.\nIf omitted: The grouping code looks for goslim_generic.obo and may attempt to obtain it if missing.\nConditions: Slim terms used as headers must also occur in the full graph. Supply the resource for offline runs.\nExample: slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--slims"
          }
        },
        {
          "id": "section_file",
          "label": "Section definitions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--sections",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set named groups and their header GO identifiers.\nValue: A GOATOOLS section text file with section headings and GO IDs.\nIf omitted: Use the default grouping headers.\nConditions: On compare_gos a supplied section file takes precedence over -S.\nExample: sections.txt groups the demonstration terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sections",
            "short": "-s"
          }
        },
        {
          "id": "section_module",
          "label": "Packaged sections module",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-S",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Read a SECTIONS collection from an importable module.\nValue: One dotted Python module name already available to the release.\nIf omitted: Use the section file if provided or the default headers.\nConditions: On compare_gos the explicit --sections file takes precedence. Choose a trusted module from the packaged environment.\nExample: goatools.test_data.sections.gjoneska_pfenning",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        },
        {
          "id": "comparison",
          "label": "Text comparison",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--ofile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the membership markers, term IDs and legend to a text report.\nValue: A writable relative filename.\nIf omitted: With neither report selected the comparison and its key appear on stdout.\nConditions: May be combined with --xlsx. Use separate destinations.\nExample: comparison.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ofile",
            "short": "-o"
          }
        },
        {
          "id": "comparison_book",
          "label": "Comparison workbook",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--xlsx",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a spreadsheet with one membership column per input list.\nValue: An XLSX filename.\nIf omitted: No comparison workbook is written.\nConditions: A second text file with the same stem plus _desc.txt is written beside the workbook.\nExample: comparison.xlsx also creates comparison_desc.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--xlsx"
          }
        },
        {
          "id": "verbose",
          "label": "Include grouping headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--verbose"
          },
          "doc": "Purpose: Add detailed group-header rows and extra columns to the comparison.\nValue: A switch with no following value.\nIf omitted: Emit the shorter form of the comparison.\nConditions: The result still follows the input-file order.\nExample: Enable --verbose.",
          "taffish:cli": {
            "origin": "local",
            "long": "--verbose",
            "short": "-v"
          }
        },
        {
          "id": "gaf",
          "label": "GAF annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--gaf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read gene-to-term evidence for counts and annotation-dependent labels.\nValue: A readable Gene Association Format file.\nIf omitted: No GAF-derived annotation counts are loaded.\nConditions: Use a single annotation source for an unambiguous report and IDs that match the ontology.\nExample: annotations.gaf",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaf"
          }
        },
        {
          "id": "gene2go",
          "label": "NCBI gene2go annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--gene2go",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxon-specific mappings from NCBI Gene identifiers to GO terms.\nValue: An NCBI gene2go table with taxon, GeneID, GO ID, evidence and category columns.\nIf omitted: No gene2go annotations are used.\nConditions: Choose the intended taxon and an ontology containing the table's terms. go_plot checks for an explicit --taxid.\nExample: gene2go with taxon 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2go"
          }
        },
        {
          "id": "stat_taxon",
          "label": "Annotation taxon",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Select the organism when reading an NCBI gene2go table.\nValue: An integer NCBI taxonomy identifier.\nIf omitted: For compare_gos, wr_hier and wr_sections the gene2go reader selects human (9606). go_plot rejects gene2go without an explicit taxon.\nConditions: Used with --gene2go. The fixture includes a second species to distinguish the selection.\nExample: 9606 selects the human example records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the group membership table on stdout when neither named output is requested. Loading messages and counts share stdout.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Comparison tables and legends",
          "doc": "A named text report and/or XLSX workbook. Every workbook adds a same-stem _desc.txt legend.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt",
              "*.xlsx",
              "*/*.xlsx"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the group membership table on stdout when neither named output is requested. Loading messages and counts share stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt, xlsx. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "go_sets"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_file"
              },
              {
                "input": "section_module"
              },
              {
                "input": "comparison"
              },
              {
                "input": "comparison_book"
              },
              {
                "input": "verbose"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-go_sets",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "go_sets"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "go_sets"
                  },
                  "min": 2
                }
              ]
            },
            "doc": "A comparison needs at least two files.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "stdout",
            "label": "Read the comparison on stdout",
            "doc": "Compare two lists and read the membership markers and legend on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "go_sets"
              },
              {
                "input": "section_file"
              },
              {
                "input": "section_module"
              },
              {
                "input": "comparison"
              },
              {
                "input": "comparison_book"
              },
              {
                "input": "verbose"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              }
            ],
            "common": [
              {
                "input": "go_sets"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare two lists and read the membership markers and legend on stdout. Read the group membership table on stdout when neither named output is requested. Loading messages and counts share stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-stdout",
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
                            "input": "go_sets"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_sets"
                          },
                          "min": 2
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "comparison"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "comparison_book"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "text",
            "label": "Write a text comparison",
            "doc": "Read one text report containing the ordered presence markers and GO terms.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "comparison"
              },
              {
                "input": "go_sets"
              },
              {
                "input": "section_file"
              },
              {
                "input": "section_module"
              },
              {
                "input": "comparison_book"
              },
              {
                "input": "verbose"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              }
            ],
            "common": [
              {
                "input": "go_sets"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "comparison"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read one text report containing the ordered presence markers and GO terms. The run wrote comparison.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "comparison.txt"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compare-gaf",
                "doc": "Read one text report containing the ordered presence markers and GO terms. The run wrote gaf.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "gaf"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gaf"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "gaf.txt"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compare-gene2go",
                "doc": "Read one text report containing the ordered presence markers and GO terms. The run wrote ncbi.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "stat_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "ncbi.txt"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compare-default-annotation-taxon",
                "doc": "Read one text report containing the ordered presence markers and GO terms. The run wrote ncbi.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "ncbi.txt"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compare-module",
                "doc": "Read one text report containing the ordered presence markers and GO terms. The run wrote module.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_module"
                    },
                    "value": "goatools.test_data.sections.gjoneska_pfenning"
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "module.txt"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-text",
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
                            "input": "go_sets"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_sets"
                          },
                          "min": 2
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "comparison"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "workbook",
            "label": "Write a workbook and its key",
            "doc": "Choose an XLSX filename. Retrieve its companion _desc.txt legend and any separately requested text comparison.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "comparison_book"
              },
              {
                "input": "go_sets"
              },
              {
                "input": "section_file"
              },
              {
                "input": "section_module"
              },
              {
                "input": "comparison"
              },
              {
                "input": "verbose"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              }
            ],
            "common": [
              {
                "input": "go_sets"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "comparison_book"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose an XLSX filename. Retrieve its companion _desc.txt legend and any separately requested text comparison. The run wrote comparison.xlsx, comparison_desc.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison_book"
                    },
                    "value": "comparison.xlsx"
                  },
                  {
                    "ref": {
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "compare-three",
                "doc": "Choose an XLSX filename. Retrieve its companion _desc.txt legend and any separately requested text comparison. The run wrote three sets.txt, three.xlsx, three_desc.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": "three sets.txt"
                  },
                  {
                    "ref": {
                      "input": "comparison_book"
                    },
                    "value": "three.xlsx"
                  },
                  {
                    "ref": {
                      "input": "section_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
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
                      "input": "go_sets"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "group A.txt"
                      },
                      {
                        "class": "File",
                        "location": "group B.txt"
                      },
                      {
                        "class": "File",
                        "location": "group C.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-workbook",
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
                            "input": "go_sets"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_sets"
                          },
                          "min": 2
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "comparison_book"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the group membership table on stdout when neither named output is requested. Loading messages and counts share stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Comparison tables and legends",
            "doc": "A named text report and/or XLSX workbook. Every workbook adds a same-stem _desc.txt legend.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/compare_gos.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#fetch-associations",
      "class": "CommandLineTool",
      "label": "Retrieve GO associations for one taxon",
      "doc": "Query a GOlr-compatible Solr service by NCBI taxon. Receive TSV rows containing a gene label and a semicolon-separated list of terms. Offline verification used fixed local replies.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "fetch_associations"
      ],
      "inputs": [
        {
          "id": "taxon",
          "label": "GOlr taxon identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "--taxon_id",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Request bioentity records associated with one specific taxon.\nValue: An NCBI taxonomy identifier written as one token.\nIf omitted: The GOlr command requires the identifier.\nConditions: The service must index that organism or strain. A zero-result query ends with a diagnostic.\nExample: 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxon_id"
          }
        },
        {
          "id": "service",
          "label": "GOlr endpoint",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--golr_url",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the Solr endpoint used for the association request.\nValue: A GOlr-compatible HTTP or HTTPS base URL.\nIf omitted: The release uses http://golr.geneontology.org/solr/.\nConditions: Real results depend on connectivity and service contents. The offline example uses a local response fixture.\nExample: http://ontology.example.test/solr/ in the offline endpoint example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--golr_url"
          }
        },
        {
          "id": "max_rows",
          "label": "Maximum rows requested",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--max_rows"
          },
          "doc": "Purpose: Limit the number of bioentity records requested from GOlr.\nValue: An integer count of returned records, including records that lack annotations.\nIf omitted: Request up to 100000 records.\nConditions: The program reports an error when the returned row count equals the limit. A successful complete request needs room above that count.\nExample: 10 for a test response containing three bioentities.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_rows"
          }
        },
        {
          "id": "associations_out",
          "label": "Association table",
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
          "doc": "Purpose: Write gene labels and semicolon-separated GO IDs to a file.\nValue: A writable text filename. Each data row contains two tab-separated fields.\nIf omitted: Print data rows on stdout.\nConditions: Records without annotations are reported on stderr and omitted from the data rows.\nExample: human.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Without -o stdout contains a gene label and semicolon-separated GO terms per tab-separated row. With -o stdout reports the written filename.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Association table",
          "doc": "With -o, the named file contains the data. Each emitted row has a symbol and GO-ID list.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Without -o stdout contains a gene label and semicolon-separated GO terms per tab-separated row. With -o stdout reports the written filename."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: tsv, txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "taxon"
              },
              {
                "input": "service"
              },
              {
                "input": "max_rows"
              },
              {
                "input": "associations_out"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-taxon",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "taxon"
              }
            },
            "doc": "The GOlr command requires the identifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "stream",
            "label": "Read association rows on stdout",
            "doc": "Supply the taxon and read data rows on stdout. Stderr records query counts and genes without annotations.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "taxon"
              },
              {
                "input": "service"
              },
              {
                "input": "max_rows"
              },
              {
                "input": "associations_out"
              }
            ],
            "common": [
              {
                "input": "taxon"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the taxon and read data rows on stdout. Stderr records query counts and genes without annotations. Without -o stdout contains a gene label and semicolon-separated GO terms per tab-separated row. With -o stdout reports the written filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "9606"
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
                        "input": "taxon"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "associations_out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "file",
            "label": "Write association rows to a file",
            "doc": "Choose a taxon, a row limit above the response size and a writable TSV path.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "taxon"
              },
              {
                "input": "associations_out"
              },
              {
                "input": "max_rows"
              },
              {
                "input": "service"
              }
            ],
            "common": [
              {
                "input": "taxon"
              },
              {
                "input": "associations_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a taxon, a row limit above the response size and a writable TSV path. The run wrote human.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "9606"
                  },
                  {
                    "ref": {
                      "input": "associations_out"
                    },
                    "value": "human.tsv"
                  },
                  {
                    "ref": {
                      "input": "max_rows"
                    },
                    "value": 10
                  }
                ]
              },
              {
                "key": "fetch-endpoint",
                "doc": "Choose a taxon, a row limit above the response size and a writable TSV path. The run wrote mouse.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "taxon"
                    },
                    "value": "10090"
                  },
                  {
                    "ref": {
                      "input": "service"
                    },
                    "value": "http://ontology.example.test/solr/"
                  },
                  {
                    "ref": {
                      "input": "max_rows"
                    },
                    "value": 5
                  },
                  {
                    "ref": {
                      "input": "associations_out"
                    },
                    "value": "mouse.tsv"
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
                        "input": "taxon"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "associations_out"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Without -o stdout contains a gene label and semicolon-separated GO terms per tab-separated row. With -o stdout reports the written filename.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Association table",
            "doc": "With -o, the named file contains the data. Each emitted row has a symbol and GO-ID list.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/fetch_associations.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#find-enrichment",
      "class": "CommandLineTool",
      "label": "Test a study for GO enrichment",
      "doc": "Provide study identifiers, population identifiers and associations in that order. Use identifiers that match the annotation table. Inspect the requested report and the diagnostics even after a zero exit. Equivalent direct wrapper invocation: taf-goatools find_enrichment.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "find_enrichment"
      ],
      "inputs": [
        {
          "id": "study",
          "label": "Study identifiers",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the set of genes or proteins to test for enrichment.\nValue: Text file with one nonempty identifier per line.\nIf omitted: The first positional file is required for data analysis.\nConditions: Use the same ID representation as the background and associations. Purely numeric population IDs trigger integer conversion.\nExample: study.txt contains the three demonstration gene IDs."
        },
        {
          "id": "population",
          "label": "Population or comparison group",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Define the background or, with --compare, the second study group.\nValue: Text file with one identifier per line.\nIf omitted: The second positional file is required for data analysis.\nConditions: For an ordinary background the fraction of study IDs in it must exceed --min_overlap. With --compare shared IDs are removed from both sides.\nExample: population.txt is the ordinary background. comparison.txt is an independent comparison group."
        },
        {
          "id": "annotations",
          "label": "Gene-to-GO association table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Link the input items to terms used in the enrichment tests.\nValue: One local id2gos, gene2go, GAF or GPAD file.\nIf omitted: Analysis requires a third positional file.\nConditions: Make the format and identifiers agree with the study and population. A mismatched table may yield exit zero and no report.\nExample: association.txt with --annofmt id2gos"
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "format",
          "label": "Association format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "gene2go",
                "gaf",
                "gpad",
                "id2gos"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--annofmt"
          },
          "doc": "Purpose: Choose the reader for the third positional file.\nValue: gene2go reads NCBI Gene associations, gaf reads GAF, gpad reads GPAD, and id2gos reads an identifier-to-term list.\nIf omitted: Try to identify the format from the supplied filename and native reader logic.\nConditions: An explicit reader still requires matching table contents and matching input IDs.\nExample: id2gos for association.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--annofmt"
          }
        },
        {
          "id": "enrich_taxon",
          "label": "Taxon for enrichment associations",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Choose a species from a multispecies NCBI gene2go table.\nValue: An integer NCBI taxonomy ID.\nIf omitted: Use 9606 for gene2go.\nConditions: The taxon is passed to the gene2go reader. Other readers use their own records.\nExample: 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        },
        {
          "id": "alpha",
          "label": "Test-wise alpha",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--alpha"
          },
          "doc": "Purpose: Set the alpha used by the selected multiple-testing methods.\nValue: A test-wise significance threshold, expressed as a probability.\nIf omitted: Use 0.05.\nConditions: The reporting threshold --pval is a separate setting.\nExample: 0.01",
          "taffish:cli": {
            "origin": "local",
            "long": "--alpha"
          }
        },
        {
          "id": "pval",
          "label": "Report threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--pval"
          },
          "doc": "Purpose: Select the results retained for reporting.\nValue: A probability. With 0 <= value < 1 the selected statistic must be less than or equal to this value. Use 1 to retain all records.\nIf omitted: Use 0.05.\nConditions: The tested statistic depends on --pval_field and the methods requested.\nExample: 1 to examine every term in the toy population.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pval"
          }
        },
        {
          "id": "statistic",
          "label": "P-value field",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--pval_field",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the p-value used to retain a term in a filtered report.\nValue: A produced statistic such as uncorrected or fdr_bh, optionally with the p_ prefix.\nIf omitted: Use the sole correction when one method was requested, otherwise use the uncorrected p-value.\nConditions: For filtered output the chosen field must exist among the calculated statistics.\nExample: fdr_bh together with --method fdr_bh and --pval 0.05",
          "taffish:cli": {
            "origin": "local",
            "long": "--pval_field"
          }
        },
        {
          "id": "report",
          "label": "Enrichment report paths",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write enrichment rows to one or more destinations.\nValue: One filename, or several filenames in one comma-separated token. A .xlsx suffix requests a workbook. A .tsv suffix requests text.\nIf omitted: Print a report on stdout.\nConditions: Use distinct relative paths. Grouped .txt output is a formatted text report. The flat writer uses tabular text for non-XLSX paths.\nExample: flat.tsv,flat.xlsx",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile"
          }
        },
        {
          "id": "namespaces",
          "label": "Ontology branches",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--ns",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit the enrichment analysis to selected GO namespaces.\nValue: One comma-separated token using BP (biological process), MF (molecular function) or CC (cellular component).\nIf omitted: Use BP,MF,CC.\nConditions: Branch names are checked against the recognized abbreviations.\nExample: BP",
          "taffish:cli": {
            "origin": "local",
            "long": "--ns"
          }
        },
        {
          "id": "symbols",
          "label": "Identifier names",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--id2sym",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read an identifier-to-display-name dictionary for flat output.\nValue: Text file with an item ID and its symbol on each line.\nIf omitted: Report available item IDs without this dictionary.\nConditions: Lookup keys must match the input representation. The flat writer receives the dictionary.\nExample: tagged-symbols.tsv maps ID101 to Display101 in the named flat report.",
          "taffish:cli": {
            "origin": "local",
            "long": "--id2sym"
          }
        },
        {
          "id": "compare_groups",
          "label": "Compare two groups",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--compare"
          },
          "doc": "Purpose: Construct the background from the union of the two groups after removing shared identifiers.\nValue: A switch with no following value.\nIf omitted: Treat the second file as the existing background.\nConditions: Both positional files and the associations remain required.\nExample: Enable --compare.",
          "taffish:cli": {
            "origin": "local",
            "long": "--compare"
          }
        },
        {
          "id": "ratio",
          "label": "Minimum fold ratio for stdout",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--ratio"
          },
          "doc": "Purpose: Filter small study-to-population ratio differences from the terminal report.\nValue: A unitless ratio from 1 through 2 for the stdout reporting path.\nIf omitted: Apply the native unadjusted reporting behavior.\nConditions: The range check and ratio filtering occur in the stdout branch. Named files use a separate writer.\nExample: 1.5 in the stdout report.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ratio"
          }
        },
        {
          "id": "study_terms",
          "label": "Show study terms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--prt_study_gos_only"
          },
          "doc": "Purpose: Keep only result terms with a nonzero study count.\nValue: A switch with no following value.\nIf omitted: Results can include terms that only occur in the population.\nConditions: Combine with a liberal report threshold when inspecting all study-associated terms.\nExample: Enable --prt_study_gos_only.",
          "taffish:cli": {
            "origin": "local",
            "long": "--prt_study_gos_only"
          }
        },
        {
          "id": "indent",
          "label": "Indent GO terms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--indent"
          },
          "doc": "Purpose: Indent reported GO identifiers to indicate their place in the hierarchy.\nValue: A switch with no following value.\nIf omitted: Use plain GO identifiers in the flat report.\nConditions: A displayed identifier may gain leading dots in the TSV.\nExample: Enable --indent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--indent"
          }
        },
        {
          "id": "direct_counts",
          "label": "Use direct counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--no_propagate_counts"
          },
          "doc": "Purpose: Stop propagation of item annotations to parental terms.\nValue: A switch with no following value.\nIf omitted: Include counts propagated along the active parent relations.\nConditions: This can change the terms tested and their counts.\nExample: Enable --no_propagate_counts.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_propagate_counts"
          }
        },
        {
          "id": "all_relations",
          "label": "All supported relations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--relationship"
          },
          "doc": "Purpose: Include the ontology's supported additional relationship types.\nValue: A switch with no following value.\nIf omitted: Use the command's default relation handling, including the GO is_a hierarchy.\nConditions: The selected ontology must contain the relevant edges.\nExample: Enable --relationship.",
          "taffish:cli": {
            "origin": "local",
            "long": "--relationship",
            "short": "-r"
          }
        },
        {
          "id": "relation_words",
          "label": "Relationships to propagate",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--relationships",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select named relationships for propagation in enrichment.\nValue: Separate relation words, such as part_of and regulates. The native parser also recognizes a single comma-separated argument.\nIf omitted: No explicit set of extra relations is supplied.\nConditions: Use recognized relation names. With -r the native parser selects the complete supported set.\nExample: part_of followed by regulates",
          "taffish:cli": {
            "origin": "local",
            "long": "--relationships"
          }
        },
        {
          "id": "methods",
          "label": "Correction methods",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--method",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the multiple-testing corrections calculated for each term.\nValue: One method name or a comma-separated list accepted by the installed statistics library.\nIf omitted: Apply bonferroni,sidak,holm,fdr_bh.\nConditions: Name a calculated method when selecting a corrected p-value field.\nExample: fdr_bh",
          "taffish:cli": {
            "origin": "local",
            "long": "--method"
          }
        },
        {
          "id": "obsolete",
          "label": "Obsolete terms",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "keep",
                "replace",
                "skip"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--obsolete"
          },
          "doc": "Purpose: Set the annotation reader's treatment of obsolete GO terms.\nValue: keep retains old terms, replace requests mapped replacements, and skip drops obsolete terms.\nIf omitted: Use skip.\nConditions: Replacement depends on information in the chosen ontology.\nExample: keep",
          "taffish:cli": {
            "origin": "local",
            "long": "--obsolete"
          }
        },
        {
          "id": "test",
          "label": "P-value implementation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fisher_scipy_stats"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--pvalcalc"
          },
          "doc": "Purpose: Choose the release's implementation of Fisher's exact test.\nValue: The installed release accepts fisher_scipy_stats.\nIf omitted: Use fisher_scipy_stats.\nConditions: Counts and associated terms are calculated from the supplied inputs.\nExample: fisher_scipy_stats",
          "taffish:cli": {
            "origin": "local",
            "long": "--pvalcalc"
          }
        },
        {
          "id": "overlap",
          "label": "Minimum study overlap",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--min_overlap"
          },
          "doc": "Purpose: Require sufficient overlap between the study and its background.\nValue: A fraction of study IDs. The observed fraction must be strictly greater than this threshold.\nIf omitted: Use 0.7.\nConditions: An overlap equal to the threshold is rejected. A warning can appear below 0.95 even when the run continues.\nExample: 0.6 accepts two of three study IDs in this small background.",
          "taffish:cli": {
            "origin": "local",
            "long": "--min_overlap"
          }
        },
        {
          "id": "enrich_slim",
          "label": "Enrichment grouping slim",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "--goslim",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the slim used to construct enrichment groups.\nValue: A local slim ontology in OBO format.\nIf omitted: Grouped analysis looks for goslim_generic.obo.\nConditions: Used for grouping when recognized sections are available.\nExample: slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--goslim"
          }
        },
        {
          "id": "include_evidence",
          "label": "Include evidence",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--ev_inc",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select evidence codes or groups to include when reading annotations.\nValue: A single code or group, or a comma-separated list such as ISS,ISO.\nIf omitted: No explicit evidence inclusion filter is applied.\nConditions: Use codes meaningful to the input format. The full and short evidence queries list the release's terms.\nExample: EXP",
          "taffish:cli": {
            "origin": "local",
            "long": "--ev_inc"
          }
        },
        {
          "id": "exclude_evidence",
          "label": "Exclude evidence",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--ev_exc",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select evidence codes or groups to exclude when reading annotations.\nValue: A single code or group, or a comma-separated list such as ISS,ISO.\nIf omitted: No explicit evidence exclusion filter is applied.\nConditions: Use codes meaningful to the input format. The full and short evidence queries list the release's terms.\nExample: IEA",
          "taffish:cli": {
            "origin": "local",
            "long": "--ev_exc"
          }
        },
        {
          "id": "selected_terms",
          "label": "Limit tested terms",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--go_terms",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict the enrichment run to selected GO identifiers.\nValue: One or more GO identifiers separated by commas in a single token.\nIf omitted: Test the eligible terms from the associations.\nConditions: Only terms available in the input graph and annotations can contribute.\nExample: GO:9000101,GO:9000102",
          "taffish:cli": {
            "origin": "local",
            "long": "--go_terms"
          }
        },
        {
          "id": "enrich_sections",
          "label": "Enrichment sections",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 28,
            "prefix": "--sections",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Group enrichment results under named ontology headers.\nValue: A local GOATOOLS sections file.\nIf omitted: Use flat output.\nConditions: For reproducible grouping provide both the full ontology and a matching GO slim.\nExample: sections.txt together with slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--sections"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Enrichment reports",
          "doc": "One local report per requested filename, conditional on a successful association and study match.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.xlsx",
              "*/*.xlsx",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The parser accepts --outfile_detail. This release does not write the advertised detail file. Use the verified primary report and the separate evidence-code queries.",
          "For an importable sections module use the separate packaged-module form.",
          "Native options not bound in this form: --outfile_detail, --ev_help, --ev_help_short. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: tsv, xlsx, txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "find_enrichment.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "enrich_taxon"
              },
              {
                "input": "alpha"
              },
              {
                "input": "pval"
              },
              {
                "input": "statistic"
              },
              {
                "input": "report"
              },
              {
                "input": "namespaces"
              },
              {
                "input": "symbols"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "ratio"
              },
              {
                "input": "study_terms"
              },
              {
                "input": "indent"
              },
              {
                "input": "direct_counts"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_words"
              },
              {
                "input": "methods"
              },
              {
                "input": "obsolete"
              },
              {
                "input": "test"
              },
              {
                "input": "overlap"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "include_evidence"
              },
              {
                "input": "exclude_evidence"
              },
              {
                "input": "selected_terms"
              },
              {
                "input": "enrich_sections"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-study",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "study"
              }
            },
            "doc": "The first positional file is required for data analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "need-population",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "population"
              }
            },
            "doc": "The second positional file is required for data analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "need-annotations",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "annotations"
              }
            },
            "doc": "Analysis requires a third positional file.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "terminal-ratio",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "ratio"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "ratio"
                  },
                  "value": 2
                }
              ]
            },
            "doc": "The stdout branch accepts a ratio from 1 to 2 inclusive.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ratio"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "report"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "terminal",
            "label": "Read enrichment statistics on stdout",
            "doc": "Test a study against its background and inspect the term records on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "pval"
              },
              {
                "input": "methods"
              },
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "enrich_taxon"
              },
              {
                "input": "alpha"
              },
              {
                "input": "statistic"
              },
              {
                "input": "report"
              },
              {
                "input": "namespaces"
              },
              {
                "input": "symbols"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "ratio"
              },
              {
                "input": "study_terms"
              },
              {
                "input": "indent"
              },
              {
                "input": "direct_counts"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_words"
              },
              {
                "input": "obsolete"
              },
              {
                "input": "test"
              },
              {
                "input": "overlap"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "include_evidence"
              },
              {
                "input": "exclude_evidence"
              },
              {
                "input": "selected_terms"
              },
              {
                "input": "enrich_sections"
              }
            ],
            "common": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Test a study against its background and inspect the term records on stdout. Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "methods"
                    },
                    "value": "fdr_bh"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-ratio-report",
                "doc": "Test a study against its background and inspect the term records on stdout. Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "ratio"
                    },
                    "value": 1.5
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-terminal",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "study"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "population"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "report"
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
                              "input": "compare_groups"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "compare_groups"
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
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "report",
            "label": "Write a flat enrichment report",
            "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "pval"
              },
              {
                "input": "report"
              },
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "enrich_taxon"
              },
              {
                "input": "alpha"
              },
              {
                "input": "statistic"
              },
              {
                "input": "namespaces"
              },
              {
                "input": "symbols"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "ratio"
              },
              {
                "input": "study_terms"
              },
              {
                "input": "indent"
              },
              {
                "input": "direct_counts"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_words"
              },
              {
                "input": "methods"
              },
              {
                "input": "obsolete"
              },
              {
                "input": "test"
              },
              {
                "input": "overlap"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "include_evidence"
              },
              {
                "input": "exclude_evidence"
              },
              {
                "input": "selected_terms"
              },
              {
                "input": "enrich_sections"
              }
            ],
            "common": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote enrichment.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "enrichment.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-xlsx",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote enrichment.xlsx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "enrichment.xlsx"
                  },
                  {
                    "ref": {
                      "input": "alpha"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-both-formats",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote flat.tsv, flat.xlsx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "flat.tsv,flat.xlsx"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-go-filter",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote filtered.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "selected_terms"
                    },
                    "value": "GO:9000101,GO:9000102"
                  },
                  {
                    "ref": {
                      "input": "direct_counts"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "study_terms"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "indent"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "filtered.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-terms-and-ratio",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote ratio.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "ratio"
                    },
                    "value": 1.1
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "test"
                    },
                    "value": "fisher_scipy_stats"
                  },
                  {
                    "ref": {
                      "input": "obsolete"
                    },
                    "value": "keep"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "ratio.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-relations",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote related.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "relation_words"
                    },
                    "value": [
                      "part_of"
                    ]
                  },
                  {
                    "ref": {
                      "input": "methods"
                    },
                    "value": "fdr_bh"
                  },
                  {
                    "ref": {
                      "input": "statistic"
                    },
                    "value": "fdr_bh"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "related.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-all-relations",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote all-rel.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "all_relations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "all-rel.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-tagged-gaf",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote gaf.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gaf"
                  },
                  {
                    "ref": {
                      "input": "include_evidence"
                    },
                    "value": "EXP"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "gaf.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged.gaf"
                    }
                  }
                ]
              },
              {
                "key": "enrich-tagged-gpad",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote gpad.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gpad"
                  },
                  {
                    "ref": {
                      "input": "exclude_evidence"
                    },
                    "value": "IEA"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "gpad.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged.gpad"
                    }
                  }
                ]
              },
              {
                "key": "enrich-taxid",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote genes.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gene2go"
                  },
                  {
                    "ref": {
                      "input": "enrich_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "genes.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  }
                ]
              },
              {
                "key": "enrich-auto-gaf",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote auto.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "auto.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged.gaf"
                    }
                  }
                ]
              },
              {
                "key": "enrich-adjusted-threshold",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote adjusted.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "methods"
                    },
                    "value": "fdr_bh"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 0.05
                  },
                  {
                    "ref": {
                      "input": "statistic"
                    },
                    "value": "fdr_bh"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "adjusted.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-relationship-words",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote relationships.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "relation_words"
                    },
                    "value": [
                      "part_of",
                      "regulates"
                    ]
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "relationships.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-overlap-accepted",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote overlap.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "overlap"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "overlap.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "partial-study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-symbols",
                "doc": "Choose a text or XLSX report, or name both in one comma-separated argument. Read the study count, background count and p-values from the result. The run wrote named.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "gaf"
                  },
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-symbols.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "named.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged-population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "tagged.gaf"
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
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "study"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "population"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "enrich_sections"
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
                              "input": "compare_groups"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "compare_groups"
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
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "compare",
            "label": "Test against a second group",
            "doc": "Enable --compare. The second file contains the other group; shared identifiers are removed before testing.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "namespaces"
              },
              {
                "input": "pval"
              },
              {
                "input": "methods"
              },
              {
                "input": "report"
              },
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "enrich_taxon"
              },
              {
                "input": "alpha"
              },
              {
                "input": "statistic"
              },
              {
                "input": "symbols"
              },
              {
                "input": "ratio"
              },
              {
                "input": "study_terms"
              },
              {
                "input": "indent"
              },
              {
                "input": "direct_counts"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_words"
              },
              {
                "input": "obsolete"
              },
              {
                "input": "test"
              },
              {
                "input": "overlap"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "include_evidence"
              },
              {
                "input": "exclude_evidence"
              },
              {
                "input": "selected_terms"
              },
              {
                "input": "enrich_sections"
              }
            ],
            "common": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable --compare. The second file contains the other group; shared identifiers are removed before testing. The run wrote contrast.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "compare_groups"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "namespaces"
                    },
                    "value": "BP"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "methods"
                    },
                    "value": "bonferroni"
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "contrast.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "comparison.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              },
              {
                "key": "enrich-comparison-overlap",
                "doc": "Enable --compare. The second file contains the other group; shared identifiers are removed before testing. The run wrote separate.tsv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "compare_groups"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "separate.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "overlap-comparison.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-compare",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "study"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "population"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "compare_groups"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "compare_groups"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "grouped",
            "label": "Group results using a sections file",
            "doc": "Supply the grouping headers, the full ontology and the slim. Choose the named reports and read them under their section headings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "pval"
              },
              {
                "input": "enrich_sections"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "report"
              },
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "enrich_taxon"
              },
              {
                "input": "alpha"
              },
              {
                "input": "statistic"
              },
              {
                "input": "namespaces"
              },
              {
                "input": "symbols"
              },
              {
                "input": "compare_groups"
              },
              {
                "input": "ratio"
              },
              {
                "input": "study_terms"
              },
              {
                "input": "indent"
              },
              {
                "input": "direct_counts"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_words"
              },
              {
                "input": "methods"
              },
              {
                "input": "obsolete"
              },
              {
                "input": "test"
              },
              {
                "input": "overlap"
              },
              {
                "input": "include_evidence"
              },
              {
                "input": "exclude_evidence"
              },
              {
                "input": "selected_terms"
              }
            ],
            "common": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "enrich_sections"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the grouping headers, the full ontology and the slim. Choose the named reports and read them under their section headings. The run wrote groups.tsv, groups.txt, groups.xlsx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "enrich_sections"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "enrich_slim"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "groups.xlsx,groups.txt,groups.tsv"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-grouped",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "study"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "population"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrich_sections"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrich_slim"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Enrichment reports",
            "doc": "One local report per requested filename, conditional on a successful association and study match.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#find-enrichment-module",
      "class": "CommandLineTool",
      "label": "Group enrichment results with a packaged sections module",
      "doc": "Use a module already present in the GOATOOLS environment as the source of grouping headers. Choose the ordinary enrichment form for a local text section file. Equivalent direct wrapper invocation: taf-goatools find_enrichment.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "find_enrichment"
      ],
      "inputs": [
        {
          "id": "study",
          "label": "Study identifiers",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the set of genes or proteins to test for enrichment.\nValue: Text file with one nonempty identifier per line.\nIf omitted: The first positional file is required for data analysis.\nConditions: Use the same ID representation as the background and associations. Purely numeric population IDs trigger integer conversion.\nExample: study.txt contains the three demonstration gene IDs."
        },
        {
          "id": "population",
          "label": "Population or comparison group",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Define the background or, with --compare, the second study group.\nValue: Text file with one identifier per line.\nIf omitted: The second positional file is required for data analysis.\nConditions: For an ordinary background the fraction of study IDs in it must exceed --min_overlap. With --compare shared IDs are removed from both sides.\nExample: population.txt is the ordinary background. comparison.txt is an independent comparison group."
        },
        {
          "id": "annotations",
          "label": "Gene-to-GO association table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Link the input items to terms used in the enrichment tests.\nValue: One local id2gos, gene2go, GAF or GPAD file.\nIf omitted: Analysis requires a third positional file.\nConditions: Make the format and identifiers agree with the study and population. A mismatched table may yield exit zero and no report.\nExample: association.txt with --annofmt id2gos"
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "format",
          "label": "Association format",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "gene2go",
                "gaf",
                "gpad",
                "id2gos"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--annofmt"
          },
          "doc": "Purpose: Choose the reader for the third positional file.\nValue: gene2go reads NCBI Gene associations, gaf reads GAF, gpad reads GPAD, and id2gos reads an identifier-to-term list.\nIf omitted: Try to identify the format from the supplied filename and native reader logic.\nConditions: An explicit reader still requires matching table contents and matching input IDs.\nExample: id2gos for association.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--annofmt"
          }
        },
        {
          "id": "pval",
          "label": "Report threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--pval"
          },
          "doc": "Purpose: Select the results retained for reporting.\nValue: A probability. With 0 <= value < 1 the selected statistic must be less than or equal to this value. Use 1 to retain all records.\nIf omitted: Use 0.05.\nConditions: The tested statistic depends on --pval_field and the methods requested.\nExample: 1 to examine every term in the toy population.",
          "taffish:cli": {
            "origin": "local",
            "long": "--pval"
          }
        },
        {
          "id": "enrich_module",
          "label": "Packaged enrichment sections",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--sections",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Use the header groups in an installed sections module.\nValue: A dotted module name providing SECTIONS in the packaged Python environment.\nIf omitted: Use flat enrichment output.\nConditions: Choose a trusted packaged module and a local GO slim. The ordinary enrichment form accepts a local sections file.\nExample: goatools.test_data.sections.gjoneska_pfenning",
          "taffish:cli": {
            "origin": "local",
            "long": "--sections"
          }
        },
        {
          "id": "enrich_slim",
          "label": "Enrichment grouping slim",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--goslim",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the slim used to construct enrichment groups.\nValue: A local slim ontology in OBO format.\nIf omitted: Grouped analysis looks for goslim_generic.obo.\nConditions: Used for grouping when recognized sections are available.\nExample: slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--goslim"
          }
        },
        {
          "id": "report",
          "label": "Enrichment report paths",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write enrichment rows to one or more destinations.\nValue: One filename, or several filenames in one comma-separated token. A .xlsx suffix requests a workbook. A .tsv suffix requests text.\nIf omitted: Print a report on stdout.\nConditions: Use distinct relative paths. Grouped .txt output is a formatted text report. The flat writer uses tabular text for non-XLSX paths.\nExample: flat.tsv,flat.xlsx",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Enrichment reports",
          "doc": "One local report per requested filename, conditional on a successful association and study match.",
          "outputBinding": {
            "glob": [
              "*.tsv",
              "*/*.tsv",
              "*.xlsx",
              "*/*.xlsx",
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The parser accepts --outfile_detail. This release does not write the advertised detail file. Use the verified primary report and the separate evidence-code queries.",
          "Native options not bound in this form: --taxid, --alpha, --pval_field, --ns, --id2sym, --outfile_detail, --compare, --ratio, --prt_study_gos_only, --indent, --no_propagate_counts, -r/--relationship, --relationships, --method, --obsolete, --pvalcalc, --min_overlap, --ev_inc, --ev_exc, --ev_help, --ev_help_short, --go_terms. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: tsv, xlsx, txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "find_enrichment.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "pval"
              },
              {
                "input": "enrich_module"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "report"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-study",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "study"
              }
            },
            "doc": "The first positional file is required for data analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "need-population",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "population"
              }
            },
            "doc": "The second positional file is required for data analysis.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "need-annotations",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "annotations"
              }
            },
            "doc": "Analysis requires a third positional file.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "module",
            "label": "Use a packaged sections definition",
            "doc": "Use an importable module and explicit ontology files. The spreadsheet contains grouped GO records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "format"
              },
              {
                "input": "pval"
              },
              {
                "input": "enrich_module"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "report"
              },
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              }
            ],
            "common": [
              {
                "input": "study"
              },
              {
                "input": "population"
              },
              {
                "input": "annotations"
              },
              {
                "input": "obo"
              },
              {
                "input": "enrich_module"
              },
              {
                "input": "enrich_slim"
              },
              {
                "input": "report"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an importable module and explicit ontology files. The spreadsheet contains grouped GO records. The run wrote packaged.xlsx.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "format"
                    },
                    "value": "id2gos"
                  },
                  {
                    "ref": {
                      "input": "pval"
                    },
                    "value": 1.0
                  },
                  {
                    "ref": {
                      "input": "enrich_module"
                    },
                    "value": "goatools.test_data.sections.gjoneska_pfenning"
                  },
                  {
                    "ref": {
                      "input": "enrich_slim"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "report"
                    },
                    "value": "packaged.xlsx"
                  },
                  {
                    "ref": {
                      "input": "study"
                    },
                    "value": {
                      "class": "File",
                      "location": "study.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "population"
                    },
                    "value": {
                      "class": "File",
                      "location": "population.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "annotations"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-module",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "study"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "population"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "annotations"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrich_module"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "enrich_slim"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "report"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read enrichment rows on stdout when no destination is supplied. Loading messages, statistics and warnings may share this stream. A missing report matters even on exit zero.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Enrichment reports",
            "doc": "One local report per requested filename, conditional on a successful association and study match.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/find_enrichment.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#plot-go-dag",
      "class": "CommandLineTool",
      "label": "Draw a GO subgraph",
      "doc": "Draw a DAG for selected GO terms with optional colors, annotations, labels and relationships. The JPEG/PNG/SVG or other format depends on the installed renderer and the chosen filename. PNG and SVG are verified here. Equivalent direct wrapper invocation: taf-goatools go_plot.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "go_plot"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "go_list",
          "label": "GO list for the diagram",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--go_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add GO IDs and optional node colors from a text file.\nValue: Text with GO:NNNNNNN tokens and optional matching six-digit colors.\nIf omitted: Use positional selections or the small-graph behavior.\nConditions: May be combined with positional IDs; matching identifiers share the same node.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--go_file",
            "short": "-i"
          }
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "diagram",
          "label": "DAG diagram",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the selected ontology subgraph to an image.\nValue: A writable filename with a format-bearing suffix, such as .png or .svg.\nIf omitted: One selected term produces a GO-derived PNG filename; multiple terms use go_plot.png.\nConditions: The release rejects a filename containing the literal substring obo. Supplying go_plot.png explicitly still allows single-term renaming.\nExample: branches.svg",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile",
            "short": "-o"
          }
        },
        {
          "id": "all_relations",
          "label": "All supported relations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--relationship"
          },
          "doc": "Purpose: Include the ontology's supported additional relationship types.\nValue: A switch with no following value.\nIf omitted: Use the command's default relation handling, including the GO is_a hierarchy.\nConditions: The selected ontology must contain the relevant edges.\nExample: Enable --relationship.",
          "taffish:cli": {
            "origin": "local",
            "long": "--relationship",
            "short": "-r"
          }
        },
        {
          "id": "relation_csv",
          "label": "Relationships on the diagram",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--relationships",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Draw one or more selected relationship types.\nValue: One comma-separated token from part_of, regulates, negatively_regulates and positively_regulates.\nIf omitted: Only the default hierarchy is used.\nConditions: Requires the corresponding relationship records in the OBO. --norel disables loading them.\nExample: part_of",
          "taffish:cli": {
            "origin": "local",
            "long": "--relationships"
          }
        },
        {
          "id": "gaf",
          "label": "GAF annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--gaf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read gene-to-term evidence for counts and annotation-dependent labels.\nValue: A readable Gene Association Format file.\nIf omitted: No GAF-derived annotation counts are loaded.\nConditions: Use a single annotation source for an unambiguous report and IDs that match the ontology.\nExample: annotations.gaf",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaf"
          }
        },
        {
          "id": "gpad",
          "label": "GPAD annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--gpad",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load association and evidence records for term-count labels.\nValue: A readable Gene Product Association Data file.\nIf omitted: No GPAD counts are loaded.\nConditions: Supply GO IDs present in the selected graph. Use one source of term counts.\nExample: annotations.gpad",
          "taffish:cli": {
            "origin": "local",
            "long": "--gpad"
          }
        },
        {
          "id": "id2gos",
          "label": "ID-to-GO annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--id2gos",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add counts from a local gene or protein to GO association table.\nValue: Text records with an item identifier and one or more GO IDs.\nIf omitted: No ID-to-GO table contributes counts.\nConditions: Use the identifiers and ontology release appropriate to the intended diagram.\nExample: association.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--id2gos"
          }
        },
        {
          "id": "gene2go",
          "label": "NCBI gene2go annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--gene2go",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxon-specific mappings from NCBI Gene identifiers to GO terms.\nValue: An NCBI gene2go table with taxon, GeneID, GO ID, evidence and category columns.\nIf omitted: No gene2go annotations are used.\nConditions: Choose the intended taxon and an ontology containing the table's terms. go_plot checks for an explicit --taxid.\nExample: gene2go with taxon 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2go"
          }
        },
        {
          "id": "stat_taxon",
          "label": "Annotation taxon",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Select the organism when reading an NCBI gene2go table.\nValue: An integer NCBI taxonomy identifier.\nIf omitted: For compare_gos, wr_hier and wr_sections the gene2go reader selects human (9606). go_plot rejects gene2go without an explicit taxon.\nConditions: Used with --gene2go. The fixture includes a second species to distinguish the selection.\nExample: 9606 selects the human example records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        },
        {
          "id": "title",
          "label": "Graph title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--title",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Add a heading to the rendered GO graph.\nValue: One text value, including spaces when needed.\nIf omitted: Let the renderer use its normal title behavior.\nConditions: The output format must support the rendered drawing.\nExample: Two demo branches",
          "taffish:cli": {
            "origin": "local",
            "long": "--title",
            "short": "-t"
          }
        },
        {
          "id": "parents",
          "label": "Parent counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--parentcnt"
          },
          "doc": "Purpose: Include parent counts in the GO boxes.\nValue: A switch with no following value.\nIf omitted: Hide the optional parent-count label.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --parentcnt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--parentcnt",
            "short": "-p"
          }
        },
        {
          "id": "children",
          "label": "Child counts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--childcnt"
          },
          "doc": "Purpose: Include child counts in the GO boxes.\nValue: A switch with no following value.\nIf omitted: Hide the optional child-count label.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --childcnt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--childcnt",
            "short": "-c"
          }
        },
        {
          "id": "shorten",
          "label": "Abbreviate names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--shorten"
          },
          "doc": "Purpose: Use shortened GO term names in the plotted labels.\nValue: A switch with no following value.\nIf omitted: Use the normal GO names.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --shorten.",
          "taffish:cli": {
            "origin": "local",
            "long": "--shorten"
          }
        },
        {
          "id": "hide_levels",
          "label": "Hide depth labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--no_ldr"
          },
          "doc": "Purpose: Suppress the L, D and R depth information in node labels.\nValue: A switch with no following value.\nIf omitted: Include the available depth information.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --no_ldr.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_ldr"
          }
        },
        {
          "id": "mark_alt",
          "label": "Mark alternate IDs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--mark_alt_id"
          },
          "doc": "Purpose: Request the alternate-ID marker on relevant term labels.\nValue: A switch with no following value.\nIf omitted: Do not request this marker.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --mark_alt_id.",
          "taffish:cli": {
            "origin": "local",
            "long": "--mark_alt_id"
          }
        },
        {
          "id": "descendants",
          "label": "Include children",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--draw-children"
          },
          "doc": "Purpose: Extend the drawn subgraph to descendants of the supplied sources.\nValue: A switch with no following value.\nIf omitted: Center the drawing on the sources and their ancestors.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --draw-children.",
          "taffish:cli": {
            "origin": "local",
            "long": "--draw-children"
          }
        },
        {
          "id": "letters",
          "label": "Single-letter GO aliases",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 19,
            "prefix": "--go_aliases",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Set letter aliases for selected branches.\nValue: A text file. The first character of a non-indented line gives the alias; the same line must contain its GO ID.\nIf omitted: Use the release's derived branch aliases.\nConditions: A line starting with a space does not define a letter.\nExample: letters.txt uses A for GO:9000100.",
          "taffish:cli": {
            "origin": "local",
            "long": "--go_aliases"
          }
        },
        {
          "id": "colors",
          "label": "GO color overrides",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "--go_color_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose explicit fill colors for matching source terms.\nValue: Text lines with GO identifiers and corresponding #RRGGBB colors.\nIf omitted: Use colors chosen by the plotting code.\nConditions: Select source nodes separately for a general ontology. A color-only file is not itself a reliable source list.\nExample: colors.txt matches GO:9000101 and GO:9000102.",
          "taffish:cli": {
            "origin": "local",
            "long": "--go_color_file"
          }
        },
        {
          "id": "direction",
          "label": "Graph orientation",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "TB",
                "LR",
                "BT",
                "RL"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--rankdir"
          },
          "doc": "Purpose: Set the direction in which graph ranks progress.\nValue: TB runs top to bottom, LR left to right, BT bottom to top, and RL right to left.\nIf omitted: Use the renderer's top-to-bottom layout.\nConditions: Graph layout is computed from the ontology and selected nodes.\nExample: LR",
          "taffish:cli": {
            "origin": "local",
            "long": "--rankdir"
          }
        },
        {
          "id": "no_relations",
          "label": "Skip relationship attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--norel"
          },
          "doc": "Purpose: Disable loading of extra GO relationship attributes.\nValue: A switch with no following value.\nIf omitted: Requested relations may be loaded.\nConditions: The annotation and available graph edges affect the labels and nodes that can appear.\nExample: Enable --norel.",
          "taffish:cli": {
            "origin": "local",
            "long": "--norel"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout reports the selected terms, graph size and output filename. Inspect the actual drawing for labels, colors and edges.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Rendered ontology graph",
          "doc": "One image. The native default can include the selected term's identifier and normalized name.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg",
              "*.pdf",
              "*/*.pdf",
              "*.jpg",
              "*/*.jpg",
              "*.jpeg",
              "*/*.jpeg"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout reports the selected terms, graph size and output filename. Inspect the actual drawing for labels, colors and edges."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "A manual --sections/-s graph requires goslim_generic.obo already present in the working directory. This profile cannot stage an arbitrary named file there. A grouped native SVG was verified separately. The parsed -S alone did not activate grouping in this release.",
          "Native options not bound in this form: -s/--sections, -S. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: png, svg, pdf, jpg, jpeg. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "go_plot.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "go_ids"
              },
              {
                "input": "go_list"
              },
              {
                "input": "obo"
              },
              {
                "input": "diagram"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_csv"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gpad"
              },
              {
                "input": "id2gos"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "title"
              },
              {
                "input": "parents"
              },
              {
                "input": "children"
              },
              {
                "input": "shorten"
              },
              {
                "input": "hide_levels"
              },
              {
                "input": "mark_alt"
              },
              {
                "input": "descendants"
              },
              {
                "input": "letters"
              },
              {
                "input": "colors"
              },
              {
                "input": "direction"
              },
              {
                "input": "no_relations"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "gene-taxon",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "stat_taxon"
              }
            },
            "doc": "go_plot needs a taxon for a gene2go annotation table.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "gene2go"
              }
            }
          },
          {
            "key": "one-annotation-source",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "gaf"
                }
              }
            },
            "doc": "GAF and gene2go cannot both be supplied.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "gene2go"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "terms",
            "label": "Draw selected terms",
            "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "go_list"
              },
              {
                "input": "diagram"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_csv"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gpad"
              },
              {
                "input": "id2gos"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "title"
              },
              {
                "input": "parents"
              },
              {
                "input": "children"
              },
              {
                "input": "shorten"
              },
              {
                "input": "hide_levels"
              },
              {
                "input": "mark_alt"
              },
              {
                "input": "descendants"
              },
              {
                "input": "letters"
              },
              {
                "input": "colors"
              },
              {
                "input": "direction"
              },
              {
                "input": "no_relations"
              }
            ],
            "common": [
              {
                "input": "go_ids"
              },
              {
                "input": "obo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote GO_9000101_demo_assembly_branch.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101"
                    ]
                  }
                ]
              },
              {
                "key": "graph-multi",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote branches.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "branches.svg"
                  },
                  {
                    "ref": {
                      "input": "title"
                    },
                    "value": "Two demo branches"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101",
                      "GO:9000102"
                    ]
                  }
                ]
              },
              {
                "key": "graph-annotation",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote annotated.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gaf"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gaf"
                    }
                  },
                  {
                    "ref": {
                      "input": "parents"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "children"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "shorten"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "annotated.png"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101"
                    ]
                  }
                ]
              },
              {
                "key": "graph-gpad",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote gpad.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gpad"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gpad"
                    }
                  },
                  {
                    "ref": {
                      "input": "relation_csv"
                    },
                    "value": "part_of"
                  },
                  {
                    "ref": {
                      "input": "hide_levels"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "gpad.svg"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000102"
                    ]
                  }
                ]
              },
              {
                "key": "graph-gene2go",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote counts.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "stat_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "descendants"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "counts.svg"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101"
                    ]
                  }
                ]
              },
              {
                "key": "graph-alt-letters",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote alias.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "id2gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "mark_alt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "all_relations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "letters"
                    },
                    "value": {
                      "class": "File",
                      "location": "letters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "alias.svg"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000199"
                    ]
                  }
                ]
              },
              {
                "key": "graph-inline-color",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote inline.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "inline.svg"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101#4477AA",
                      "GO:9000102#44AA77"
                    ]
                  }
                ]
              },
              {
                "key": "graph-true-letter",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote letters.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "letters"
                    },
                    "value": {
                      "class": "File",
                      "location": "letters.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "letters.svg"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101",
                      "GO:9000200",
                      "GO:9000102"
                    ]
                  }
                ]
              },
              {
                "key": "graph-selected-colors",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote chosen.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "colors"
                    },
                    "value": {
                      "class": "File",
                      "location": "colors.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "direction"
                    },
                    "value": "LR"
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "chosen.svg"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101",
                      "GO:9000102"
                    ]
                  }
                ]
              },
              {
                "key": "graph-no-rels",
                "doc": "Enter source identifiers and provide a local ontology. Read the named image or the automatically named PNG. The run wrote is-a.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_relations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "is-a.svg"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101",
                      "GO:9000102"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-terms",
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
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "file",
            "label": "Read source terms from a file",
            "doc": "Stage a text file of GO identifiers and the full ontology, then collect the rendered diagram.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "go_list"
              },
              {
                "input": "diagram"
              },
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_csv"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gpad"
              },
              {
                "input": "id2gos"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "title"
              },
              {
                "input": "parents"
              },
              {
                "input": "children"
              },
              {
                "input": "shorten"
              },
              {
                "input": "hide_levels"
              },
              {
                "input": "mark_alt"
              },
              {
                "input": "descendants"
              },
              {
                "input": "letters"
              },
              {
                "input": "colors"
              },
              {
                "input": "direction"
              },
              {
                "input": "no_relations"
              }
            ],
            "common": [
              {
                "input": "go_list"
              },
              {
                "input": "obo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage a text file of GO identifiers and the full ontology, then collect the rendered diagram. The run wrote from-file.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "go_list"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "from-file.svg"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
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
                        "input": "go_list"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "small",
            "label": "Draw a small ontology without specifying source terms",
            "doc": "Use an explicitly supplied small DAG. Below 200 lookup entries the command selects leaves when there are no explicit IDs.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "diagram"
              },
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "go_list"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "relation_csv"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gpad"
              },
              {
                "input": "id2gos"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "title"
              },
              {
                "input": "parents"
              },
              {
                "input": "children"
              },
              {
                "input": "shorten"
              },
              {
                "input": "hide_levels"
              },
              {
                "input": "mark_alt"
              },
              {
                "input": "descendants"
              },
              {
                "input": "letters"
              },
              {
                "input": "colors"
              },
              {
                "input": "direction"
              },
              {
                "input": "no_relations"
              }
            ],
            "common": [
              {
                "input": "obo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an explicitly supplied small DAG. Below 200 lookup entries the command selects leaves when there are no explicit IDs. The run wrote small.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "small.png"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "graph-colors",
                "doc": "Use an explicitly supplied small DAG. Below 200 lookup entries the command selects leaves when there are no explicit IDs. The run wrote colors.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "colors"
                    },
                    "value": {
                      "class": "File",
                      "location": "colors.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "direction"
                    },
                    "value": "LR"
                  },
                  {
                    "ref": {
                      "input": "diagram"
                    },
                    "value": "colors.svg"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-small",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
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
                              "input": "go_ids"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "go_ids"
                            },
                            "min": 1
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "go_list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout reports the selected terms, graph size and output filename. Inspect the actual drawing for labels, colors and edges.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Rendered ontology graph",
            "doc": "One image. The native default can include the selected term's identifier and normalized name.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/gosubdag_plot.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#map-to-slim",
      "class": "CommandLineTool",
      "label": "Map terms or annotations to GO slim",
      "doc": "Supply the full ontology then the slim. Select either one query term or one association table and read the mappings from stdout after the ontology-load messages. Equivalent direct wrapper invocation: taf-goatools map_to_slim.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "map_to_slim"
      ],
      "inputs": [
        {
          "id": "full_graph",
          "label": "Full ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the source ontology in which identifiers and their ancestors are resolved.\nValue: First positional GO OBO file.\nIf omitted: map_to_slim requires this file.\nConditions: It must contain the source terms and the slim ancestors you expect.\nExample: demo.obo"
        },
        {
          "id": "slim_graph",
          "label": "Slim ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the target vocabulary for the mapping.\nValue: Second positional GO slim OBO file.\nIf omitted: map_to_slim requires this file.\nConditions: The slim is interpreted with respect to the full ontology.\nExample: slim.obo"
        },
        {
          "id": "slim_term",
          "label": "Term to map",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--term",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Map one term to its direct or all available slim ancestors.\nValue: A GO identifier present in the full OBO.\nIf omitted: Supply an association file if mapping a table.\nConditions: Choose exactly one of the term and --association_file.\nExample: GO:9000101",
          "taffish:cli": {
            "origin": "local",
            "long": "--term"
          }
        },
        {
          "id": "slim_table",
          "label": "Association table to map",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--association_file",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Map the annotated terms for each input item to slim terms.\nValue: An ID-to-GO table with one gene product and its terms per record.\nIf omitted: Supply one term if mapping a single identifier.\nConditions: Mutually exclusive with --term. Terms missing from the full graph are skipped for table rows.\nExample: association.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--association_file"
          }
        },
        {
          "id": "slim_mode",
          "label": "Slim ancestors to return",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "direct",
                "all"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--slim_out"
          },
          "doc": "Purpose: Select which reachable slim terms appear.\nValue: direct retains the closest nonredundant slim matches; all adds other reachable slim ancestors.\nIf omitted: Use direct.\nConditions: Applies to both the single-term and per-item table output.\nExample: all",
          "taffish:cli": {
            "origin": "local",
            "long": "--slim_out"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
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
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "map_to_slim.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "full_graph"
              },
              {
                "input": "slim_graph"
              },
              {
                "input": "slim_term"
              },
              {
                "input": "slim_table"
              },
              {
                "input": "slim_mode"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-full_graph",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "full_graph"
              }
            },
            "doc": "map_to_slim requires this file.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "need-slim_graph",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "slim_graph"
              }
            },
            "doc": "map_to_slim requires this file.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "one-source",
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
                        "input": "slim_term"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "slim_table"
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
                        "input": "slim_table"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "slim_term"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Select exactly one of one term and an association file.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "term",
            "label": "Map one term",
            "doc": "Return the direct or all reachable slim ancestors for the supplied term.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "slim_term"
              },
              {
                "input": "full_graph"
              },
              {
                "input": "slim_graph"
              },
              {
                "input": "slim_table"
              },
              {
                "input": "slim_mode"
              }
            ],
            "common": [
              {
                "input": "full_graph"
              },
              {
                "input": "slim_graph"
              },
              {
                "input": "slim_term"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the direct or all reachable slim ancestors for the supplied term. The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "slim_term"
                    },
                    "value": "GO:9000101"
                  },
                  {
                    "ref": {
                      "input": "full_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slim_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  }
                ]
              },
              {
                "key": "slim-all",
                "doc": "Return the direct or all reachable slim ancestors for the supplied term. The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "slim_term"
                    },
                    "value": "GO:9000101"
                  },
                  {
                    "ref": {
                      "input": "slim_mode"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "full_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slim_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-term",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "full_graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slim_graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slim_term"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "slim_table"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "table",
            "label": "Map an association table",
            "doc": "Return one item and its semicolon-separated slim terms per input association.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "slim_table"
              },
              {
                "input": "full_graph"
              },
              {
                "input": "slim_graph"
              },
              {
                "input": "slim_term"
              },
              {
                "input": "slim_mode"
              }
            ],
            "common": [
              {
                "input": "full_graph"
              },
              {
                "input": "slim_graph"
              },
              {
                "input": "slim_table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return one item and its semicolon-separated slim terms per input association. The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "slim_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "full_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slim_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  }
                ]
              },
              {
                "key": "slim-assoc-all",
                "doc": "Return one item and its semicolon-separated slim terms per input association. The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "slim_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "association.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "slim_mode"
                    },
                    "value": "all"
                  },
                  {
                    "ref": {
                      "input": "full_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slim_graph"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "full_graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slim_graph"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slim_table"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "slim_term"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The ontology reader first prints two load messages. Then a term query gives a semicolon-separated list, or a table query gives tab-separated item and slim IDs.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/map_to_slim.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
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
      "stderr": ".goatools.stderr",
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
      "id": "#ncbi-gene-modules",
      "class": "CommandLineTool",
      "label": "Convert NCBI Gene tables to Python data",
      "doc": "Convert full Gene table exports with Aliases in column seven. Inspect the generated GENEID2NT records. With a combined output the first occurrence of a GeneID wins. Equivalent direct wrapper invocation: taf-goatools ncbi_gene_results_to_python.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "ncbi_gene_results_to_python"
      ],
      "inputs": [
        {
          "id": "gene_tables",
          "label": "NCBI Gene exports",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Convert one or more NCBI Gene tables into Python data modules.\nValue: Ordered full TSV exports with GeneID, Aliases in column 7, and an empty or comma-separated integer list in column 17.\nIf omitted: At least one positional file is required.\nConditions: In a merged output repeated IDs keep the first input record. A shortened seven-column table fails.\nExample: ncbi-a.tsv followed by ncbi-b.tsv"
        },
        {
          "id": "module_out",
          "label": "Python output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--outfile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the generated Python module and combine records when multiple files are supplied.\nValue: A writable module filename.\nIf omitted: Write one .py per input basename, numbering repeats of the same basename.\nConditions: The output contains a GENEID2NT mapping. Choose a fresh directory or distinct output names.\nExample: merged.py",
          "taffish:cli": {
            "origin": "local",
            "long": "--outfile",
            "short": "-o"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout reports input row counts and generated module names. The generated Python file contains the GENEID2NT dictionary.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Gene data modules",
          "doc": "One Python module per table, or one merged module with an explicit filename.",
          "outputBinding": {
            "glob": [
              "*.py",
              "*/*.py"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout reports input row counts and generated module names. The generated Python file contains the GENEID2NT dictionary."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: py. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "ncbi_gene_results_to_python.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "gene_tables"
              },
              {
                "input": "module_out"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-gene_tables",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_tables"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "gene_tables"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one positional file is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "separate",
            "label": "Create a module per input",
            "doc": "Provide one or more exports and let the program name the generated modules.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gene_tables"
              },
              {
                "input": "module_out"
              }
            ],
            "common": [
              {
                "input": "gene_tables"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide one or more exports and let the program name the generated modules. The run wrote ncbi-a.py.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene_tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ncbi-a.tsv"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "ncbi-separate",
                "doc": "Provide one or more exports and let the program name the generated modules. The run wrote ncbi-a.py, ncbi-b.py.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene_tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ncbi-a.tsv"
                      },
                      {
                        "class": "File",
                        "location": "ncbi-b.tsv"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-separate",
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
                            "input": "gene_tables"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "gene_tables"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "module_out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "named",
            "label": "Write one named module",
            "doc": "Choose a filename. Multiple exports are combined in their given order.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "module_out"
              },
              {
                "input": "gene_tables"
              }
            ],
            "common": [
              {
                "input": "gene_tables"
              },
              {
                "input": "module_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a filename. Multiple exports are combined in their given order. The run wrote named genes.py.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "module_out"
                    },
                    "value": "named genes.py"
                  },
                  {
                    "ref": {
                      "input": "gene_tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ncbi-a.tsv"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "ncbi-merge",
                "doc": "Choose a filename. Multiple exports are combined in their given order. The run wrote merged.py.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "module_out"
                    },
                    "value": "merged.py"
                  },
                  {
                    "ref": {
                      "input": "gene_tables"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ncbi-a.tsv"
                      },
                      {
                        "class": "File",
                        "location": "ncbi-b.tsv"
                      }
                    ]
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "gene_tables"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "gene_tables"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "module_out"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout reports input row counts and generated module names. The generated Python file contains the GENEID2NT dictionary.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Gene data modules",
            "doc": "One Python module per table, or one merged module with an explicit filename.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/ncbi_gene_results_to_python.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#plot-term-lineage",
      "class": "CommandLineTool",
      "label": "Draw a GO lineage or list term descriptions",
      "doc": "Draw the parents and children of one term. For descriptions this release can list a single record. Multiple distinct OBO records trigger a sorting error before plotting. Equivalent direct wrapper invocation: taf-goatools plot_go_term.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "plot_go_term"
      ],
      "inputs": [
        {
          "id": "lineage_obo",
          "label": "Lineage ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the ontology used to describe terms or draw the query lineage.\nValue: A GO OBO file in the first positional slot.\nIf omitted: Look for go-basic.obo in the current directory.\nConditions: The requested term must exist in the file. This release's --description fails on a graph containing multiple distinct records.\nExample: demo.obo for plotting, or one-node.obo for the working description example."
        },
        {
          "id": "description",
          "label": "List term descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--description"
          },
          "doc": "Purpose: Write the ontology's numeric identifiers, levels, depths and names to stdout.\nValue: A switch with no following value.\nIf omitted: Do not request the listing.\nConditions: The release fails while sorting an ordinary multirecord ontology. The verified listing uses one term.\nExample: Enable --description.",
          "taffish:cli": {
            "origin": "local",
            "long": "--description"
          }
        },
        {
          "id": "lineage_term",
          "label": "Term for the lineage",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--term",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the node whose parents and children are drawn.\nValue: An existing GO identifier.\nIf omitted: Without a term no image is drawn.\nConditions: May be paired with --description, which runs first and can fail on a multirecord graph.\nExample: GO:9000101",
          "taffish:cli": {
            "origin": "local",
            "long": "--term"
          }
        },
        {
          "id": "engine",
          "label": "Lineage drawing engine",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "pygraphviz",
                "pydot"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--engine"
          },
          "doc": "Purpose: Select the library that renders the lineage.\nValue: pygraphviz and pydot are the two installed choices.\nIf omitted: Use pygraphviz.\nConditions: The pydot wrap-width code is patched by this packaging release.\nExample: pydot",
          "taffish:cli": {
            "origin": "local",
            "long": "--engine"
          }
        },
        {
          "id": "gml",
          "label": "Add graph exchange file",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--gml"
          },
          "doc": "Purpose: Write a GML graph alongside the rendered lineage.\nValue: A switch with no following value.\nIf omitted: Write only the figure.\nConditions: Requires a plotted term. The GML uses the image stem.\nExample: Enable --gml.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gml"
          }
        },
        {
          "id": "skip_parents",
          "label": "Suppress parents",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--disable-draw-parents"
          },
          "doc": "Purpose: Omit the ancestors from the lineage drawing.\nValue: A switch with no following value.\nIf omitted: Draw the term's parents.\nConditions: Used when drawing a selected term.\nExample: Enable --disable-draw-parents.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-draw-parents"
          }
        },
        {
          "id": "skip_children",
          "label": "Suppress children",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--disable-draw-children"
          },
          "doc": "Purpose: Omit descendants from the lineage drawing.\nValue: A switch with no following value.\nIf omitted: Draw the term's children.\nConditions: Used when drawing a selected term.\nExample: Enable --disable-draw-children.",
          "taffish:cli": {
            "origin": "local",
            "long": "--disable-draw-children"
          }
        },
        {
          "id": "lineage_out",
          "label": "Lineage figure",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the name and format of the output image.\nValue: A writable filename, e.g. .pdf, .svg or .png.\nIf omitted: Use GO_lineage.pdf for a term plot.\nConditions: The suffix determines the format. --gml can add a file with the same stem.\nExample: lineage.svg",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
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
            "position": 9,
            "prefix": "--dpi"
          },
          "doc": "Purpose: Set the requested figure resolution for raster output.\nValue: An integer resolution in dots per inch.\nIf omitted: Use 96 dpi.\nConditions: Use a supported image format and output path.\nExample: 120 for children.png",
          "taffish:cli": {
            "origin": "local",
            "long": "--dpi"
          }
        },
        {
          "id": "wrap",
          "label": "Label width",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--wrap-width"
          },
          "doc": "Purpose: Control the maximum approximate width of wrapped node labels.\nValue: An integer number of characters.\nIf omitted: Use 999 characters.\nConditions: Rendering details depend on the engine. The packaged pydot path was tested.\nExample: 12",
          "taffish:cli": {
            "origin": "local",
            "long": "--wrap-width"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read ontology and queried-term details on stdout. A successful one-node description prints its term, level, depth and name.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Lineage figure and graph",
          "doc": "One figure for a term query. --gml also writes a GML file using that figure's stem.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png",
              "*.svg",
              "*/*.svg",
              "*.pdf",
              "*/*.pdf",
              "*.gml",
              "*/*.gml"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read ontology and queried-term details on stdout. A successful one-node description prints its term, level, depth and name."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: png, svg, pdf, gml. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "plot_go_term.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "lineage_obo"
              },
              {
                "input": "description"
              },
              {
                "input": "lineage_term"
              },
              {
                "input": "engine"
              },
              {
                "input": "gml"
              },
              {
                "input": "skip_parents"
              },
              {
                "input": "skip_children"
              },
              {
                "input": "lineage_out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "wrap"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "plot",
            "label": "Draw a term and its lineage",
            "doc": "Choose a term and an ontology. Collect a PDF by default, a named image on request, and a GML sidecar if selected.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "lineage_term"
              },
              {
                "input": "lineage_obo"
              },
              {
                "input": "description"
              },
              {
                "input": "engine"
              },
              {
                "input": "gml"
              },
              {
                "input": "skip_parents"
              },
              {
                "input": "skip_children"
              },
              {
                "input": "lineage_out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "wrap"
              }
            ],
            "common": [
              {
                "input": "lineage_obo"
              },
              {
                "input": "lineage_term"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose a term and an ontology. Collect a PDF by default, a named image on request, and a GML sidecar if selected. The run wrote GO_lineage.pdf.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineage_term"
                    },
                    "value": "GO:9000101"
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "lineage-svg",
                "doc": "Choose a term and an ontology. Collect a PDF by default, a named image on request, and a GML sidecar if selected. The run wrote lineage.gml, lineage.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineage_term"
                    },
                    "value": "GO:9000101"
                  },
                  {
                    "ref": {
                      "input": "engine"
                    },
                    "value": "pydot"
                  },
                  {
                    "ref": {
                      "input": "gml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lineage_out"
                    },
                    "value": "lineage.svg"
                  },
                  {
                    "ref": {
                      "input": "wrap"
                    },
                    "value": 12
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "lineage-no-parents",
                "doc": "Choose a term and an ontology. Collect a PDF by default, a named image on request, and a GML sidecar if selected. The run wrote children.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineage_term"
                    },
                    "value": "GO:9000100"
                  },
                  {
                    "ref": {
                      "input": "skip_parents"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lineage_out"
                    },
                    "value": "children.png"
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 120
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "lineage-no-children",
                "doc": "Choose a term and an ontology. Collect a PDF by default, a named image on request, and a GML sidecar if selected. The run wrote parents.gml, parents.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "lineage_term"
                    },
                    "value": "GO:9000100"
                  },
                  {
                    "ref": {
                      "input": "skip_children"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "engine"
                    },
                    "value": "pygraphviz"
                  },
                  {
                    "ref": {
                      "input": "gml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lineage_out"
                    },
                    "value": "parents.svg"
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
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
                      "op": "defined",
                      "ref": {
                        "input": "lineage_obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_term"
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
                              "input": "description"
                            }
                          },
                          {
                            "op": "eq",
                            "ref": {
                              "input": "description"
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
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "list",
            "label": "List a one-node ontology",
            "doc": "Supply an OBO with exactly one term and request its description. The term record appears on stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "description"
              },
              {
                "input": "lineage_obo"
              },
              {
                "input": "lineage_term"
              },
              {
                "input": "engine"
              },
              {
                "input": "gml"
              },
              {
                "input": "skip_parents"
              },
              {
                "input": "skip_children"
              },
              {
                "input": "lineage_out"
              },
              {
                "input": "dpi"
              },
              {
                "input": "wrap"
              }
            ],
            "common": [
              {
                "input": "lineage_obo"
              },
              {
                "input": "description"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an OBO with exactly one term and request its description. The term record appears on stdout. Read ontology and queried-term details on stdout. A successful one-node description prints its term, level, depth and name.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "description"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "one-node.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_obo"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "description"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "description"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "lineage_term"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "list-and-plot",
            "label": "List and draw a one-node ontology",
            "doc": "With one term, the native listing completes before the lineage is rendered.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "description"
              },
              {
                "input": "lineage_term"
              },
              {
                "input": "lineage_out"
              },
              {
                "input": "lineage_obo"
              },
              {
                "input": "engine"
              },
              {
                "input": "gml"
              },
              {
                "input": "skip_parents"
              },
              {
                "input": "skip_children"
              },
              {
                "input": "dpi"
              },
              {
                "input": "wrap"
              }
            ],
            "common": [
              {
                "input": "lineage_obo"
              },
              {
                "input": "description"
              },
              {
                "input": "lineage_term"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With one term, the native listing completes before the lineage is rendered. The run wrote one.svg.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "description"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "lineage_term"
                    },
                    "value": "GO:0008150"
                  },
                  {
                    "ref": {
                      "input": "lineage_out"
                    },
                    "value": "one.svg"
                  },
                  {
                    "ref": {
                      "input": "lineage_obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "one-node.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list-and-plot",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_obo"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "description"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "description"
                          },
                          "value": true
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "lineage_term"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read ontology and queried-term details on stdout. A successful one-node description prints its term, level, depth and name.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Lineage figure and graph",
            "doc": "One figure for a term query. --gml also writes a GML file using that figure's stem.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/plot_go_term.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#print-terms",
      "class": "CommandLineTool",
      "label": "Print GO term stanzas",
      "doc": "Choose IDs explicitly, read at most one positional GO list, combine the two sources, or search term names. Stdout contains matching OBO stanzas and a final count.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "prt_terms"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "terms_file",
          "label": "Positional GO list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read additional term identifiers from a positional text file.\nValue: At most one file containing GO:NNNNNNN identifiers.\nIf omitted: Use positional GO IDs or a name search.\nConditions: The file is a positional argument after the IDs. --ifile does not select these terms in this version.\nExample: group A.txt"
        },
        {
          "id": "search_name",
          "label": "Term-name substring",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--name",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Find terms whose name contains the supplied text.\nValue: A case-sensitive substring of the OBO name.\nIf omitted: Use IDs obtained from positional arguments.\nConditions: Name lookup occurs only when the explicit ID and file inputs yield no terms. A missing name yields zero term records.\nExample: demo assembly",
          "taffish:cli": {
            "origin": "local",
            "long": "--name",
            "short": "-n"
          }
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The documented -i/--ifile option does not reach the term selector in this release. Use the positional file field.",
          "Native options not bound in this form: -i/--ifile. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "go_ids"
              },
              {
                "input": "terms_file"
              },
              {
                "input": "search_name"
              },
              {
                "input": "obo"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "ids",
            "label": "Print named identifiers",
            "doc": "Select one or more GO identifiers from the full ontology.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "terms_file"
              },
              {
                "input": "search_name"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select one or more GO identifiers from the full ontology. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101",
                      "GO:9000102"
                    ]
                  }
                ]
              },
              {
                "key": "terms-id-over-name",
                "doc": "Select one or more GO identifiers from the full ontology. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "search_name"
                    },
                    "value": "demo assembly"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000102"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ids",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "terms_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "file",
            "label": "Print terms from a list",
            "doc": "Stage a GO list as a positional file. Optional explicit IDs are unioned with the IDs read from the file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "terms_file"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "search_name"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "terms_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage a GO list as a positional file. Optional explicit IDs are unioned with the IDs read from the file. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "terms_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              },
              {
                "key": "terms-mixed",
                "doc": "Stage a GO list as a positional file. Optional explicit IDs are unioned with the IDs read from the file. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000200"
                    ]
                  },
                  {
                    "ref": {
                      "input": "terms_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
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
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "terms_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "name",
            "label": "Find terms by case-sensitive name",
            "doc": "Use a name or substring as the sole selection and read matching records and their count.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "search_name"
              },
              {
                "input": "obo"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "terms_file"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "search_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a name or substring as the sole selection and read matching records and their count. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "search_name"
                    },
                    "value": "demo assembly branch"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "terms-partial-name",
                "doc": "Use a name or substring as the sole selection and read matching records and their count. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "search_name"
                    },
                    "value": "demo assembly"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              },
              {
                "key": "terms-missing-name",
                "doc": "Use a name or substring as the sole selection and read matching records and their count. Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "search_name"
                    },
                    "value": "no such demo term"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-name",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "search_name"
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
                              "input": "go_ids"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "go_ids"
                            },
                            "min": 1
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "terms_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout includes selected [Term] stanzas and a final count. The release can also preserve [Typedef] material from the source. Inspect the count when nothing matches.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/prt_terms.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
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
      "stderr": ".goatools.stderr",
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
      "id": "#write-hierarchy",
      "class": "CommandLineTool",
      "label": "Print or save the GO hierarchy",
      "doc": "Select starting GO terms and a local ontology. Read the hierarchy on stdout, save it under a chosen path, or request an automatic name. Text selections for marked and retained GO IDs accept comma-separated identifiers. Equivalent direct wrapper invocation: taf-goatools wr_hier.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_hier"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "starts_file",
          "label": "Hierarchy starting list",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add starting terms read from a file to any positional starting IDs.\nValue: Text containing GO:NNNNNNN tokens.\nIf omitted: Use the positional IDs or the small-DAG fallback.\nConditions: With no selected start, the release can enumerate a DAG containing fewer than 100 records.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "dag",
          "label": "Hierarchy ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--dag",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the parent and child relationships used to print the hierarchy.\nValue: A local ontology file in OBO format.\nIf omitted: Look for go-basic.obo in the working directory.\nConditions: Use an ontology that contains the indicated starting IDs and any desired relationship attributes.\nExample: demo.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--dag"
          }
        },
        {
          "id": "hier_out",
          "label": "Hierarchy report",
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
          "doc": "Purpose: Write the hierarchy lines to a named text file.\nValue: One writable relative path.\nIf omitted: Without -o or -f the report appears on stdout.\nConditions: May be combined with -f to write two reports.\nExample: hierarchy.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "auto_name",
          "label": "Automatic hierarchy filename",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-f"
          },
          "doc": "Purpose: Write a file named for the first selected start term, with _up for upward reports.\nValue: A switch with no following value.\nIf omitted: There is no automatically named file.\nConditions: With several starts, use -o to choose a predictable name. Both outputs can be enabled.\nExample: Enable -f.",
          "taffish:cli": {
            "origin": "local",
            "short": "-f"
          }
        },
        {
          "id": "up",
          "label": "Follow ancestors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--up"
          },
          "doc": "Purpose: Trace an upward hierarchy from the selected term or terms toward their roots.\nValue: A switch with no following value.\nIf omitted: Print the lower hierarchy rooted at each starting term.\nConditions: The selected OBO must contain the start terms.\nExample: Enable --up.",
          "taffish:cli": {
            "origin": "local",
            "long": "--up"
          }
        },
        {
          "id": "gaf",
          "label": "GAF annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--gaf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read gene-to-term evidence for counts and annotation-dependent labels.\nValue: A readable Gene Association Format file.\nIf omitted: No GAF-derived annotation counts are loaded.\nConditions: Use a single annotation source for an unambiguous report and IDs that match the ontology.\nExample: annotations.gaf",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaf"
          }
        },
        {
          "id": "gene2go",
          "label": "NCBI gene2go annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--gene2go",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxon-specific mappings from NCBI Gene identifiers to GO terms.\nValue: An NCBI gene2go table with taxon, GeneID, GO ID, evidence and category columns.\nIf omitted: No gene2go annotations are used.\nConditions: Choose the intended taxon and an ontology containing the table's terms. go_plot checks for an explicit --taxid.\nExample: gene2go with taxon 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2go"
          }
        },
        {
          "id": "stat_taxon",
          "label": "Annotation taxon",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Select the organism when reading an NCBI gene2go table.\nValue: An integer NCBI taxonomy identifier.\nIf omitted: For compare_gos, wr_hier and wr_sections the gene2go reader selects human (9606). go_plot rejects gene2go without an explicit taxon.\nConditions: Used with --gene2go. The fixture includes a second species to distinguish the selection.\nExample: 9606 selects the human example records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        },
        {
          "id": "no_indent",
          "label": "Suppress indentation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--no_indent"
          },
          "doc": "Purpose: Remove the hierarchy indentation marks from the report.\nValue: A switch with no following value.\nIf omitted: Include the normal indentation.\nConditions: Applies to rendered hierarchy text.\nExample: Enable --no_indent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_indent"
          }
        },
        {
          "id": "max_indent",
          "label": "Depth limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--max_indent"
          },
          "doc": "Purpose: Limit how far down the report is printed relative to each start.\nValue: Integer indentation depth as interpreted by this release.\nIf omitted: Use the full available depth.\nConditions: In this legacy parser an integer zero drops out of the option dictionary.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_indent"
          }
        },
        {
          "id": "concise",
          "label": "Compress repeated branches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--concise"
          },
          "doc": "Purpose: Request compression of a previously printed branch, which can be marked with equals signs.\nValue: A switch with no following value.\nIf omitted: Use the regular traversal output.\nConditions: A tree without repeated branches may show no difference.\nExample: Enable --concise.",
          "taffish:cli": {
            "origin": "local",
            "long": "--concise"
          }
        },
        {
          "id": "dash_len",
          "label": "Width of dash column",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--dash_len"
          },
          "doc": "Purpose: Set the printed width of the hierarchy dash column.\nValue: An integer character count.\nIf omitted: Use the native width of 6.\nConditions: A zero is dropped by the legacy parser.\nExample: 4",
          "taffish:cli": {
            "origin": "local",
            "long": "--dash_len"
          }
        },
        {
          "id": "all_relations",
          "label": "All supported relations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--relationship"
          },
          "doc": "Purpose: Include the ontology's supported additional relationship types.\nValue: A switch with no following value.\nIf omitted: Use the command's default relation handling, including the GO is_a hierarchy.\nConditions: The selected ontology must contain the relevant edges.\nExample: Enable --relationship.",
          "taffish:cli": {
            "origin": "local",
            "long": "--relationship",
            "short": "-r"
          }
        },
        {
          "id": "marks",
          "label": "Mark specified nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--item_marks",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Mark specified nodes in the displayed hierarchy.\nValue: List the IDs of the selected nodes in one comma-separated string.\nIf omitted: With annotations the program may derive a default set. Otherwise this selection is unset.\nConditions: For a restricted traversal include starting points and required ancestors. Empty or unrecognized input can fail.\nExample: GO:9000101,GO:9000102",
          "taffish:cli": {
            "origin": "local",
            "long": "--item_marks"
          }
        },
        {
          "id": "filter",
          "label": "Retain only specified nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--include_only",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain only specified nodes in the displayed hierarchy.\nValue: List the IDs of the selected nodes in one comma-separated string.\nIf omitted: With annotations the program may derive a default set. Otherwise this selection is unset.\nConditions: For a restricted traversal include starting points and required ancestors. Empty or unrecognized input can fail.\nExample: GO:9000101,GO:9000102",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_only"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Hierarchy reports",
          "doc": "One explicitly named or automatically named text report, or both if both options are present.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The node selection options each accept either one comma-separated argument or a file. Choose the hierarchy form for the types of your two selections."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "wr_hier.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "go_ids"
              },
              {
                "input": "starts_file"
              },
              {
                "input": "dag"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "auto_name"
              },
              {
                "input": "up"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "no_indent"
              },
              {
                "input": "max_indent"
              },
              {
                "input": "concise"
              },
              {
                "input": "dash_len"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "start",
            "label": "Traverse from specified terms",
            "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "starts_file"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "auto_name"
              },
              {
                "input": "up"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "no_indent"
              },
              {
                "input": "max_indent"
              },
              {
                "input": "concise"
              },
              {
                "input": "dash_len"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter"
              }
            ],
            "common": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000100"
                    ]
                  }
                ]
              },
              {
                "key": "hier-up",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote hier_GO9000101_up.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "up"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "auto_name"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101"
                    ]
                  }
                ]
              },
              {
                "key": "hier-two-files",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote hier_GO9000101_up.txt, named.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "up"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "auto_name"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "named.txt"
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000101"
                    ]
                  }
                ]
              },
              {
                "key": "hier-gaf",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote evidence.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gaf"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gaf"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "evidence.txt"
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-gene2go",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote annotated.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "stat_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "annotated.txt"
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-default-annotation-taxon",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote annotated.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "annotated.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-marked-ids",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote selected.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "marks"
                    },
                    "value": "GO:9000101,GO:9000102"
                  },
                  {
                    "ref": {
                      "input": "filter"
                    },
                    "value": "GO:0008150,GO:9000100,GO:9000101,GO:9000102"
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "selected.txt"
                  },
                  {
                    "ref": {
                      "input": "all_relations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-styled",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote style.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_indent"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "concise"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dash_len"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "style.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-plain",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote plain.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "plain.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              },
              {
                "key": "hier-combined",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote combined.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "starts_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "one-term.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "combined.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:9000200"
                    ]
                  }
                ]
              },
              {
                "key": "hier-root-abbreviation",
                "doc": "Supply starting IDs and choose descendants or ancestors. Use -f and/or -o when saving the hierarchy. The run wrote depth.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "max_indent"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "depth.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "BP"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-start",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "list",
            "label": "Traverse from a list",
            "doc": "Supply starting terms in a file. Additional positional starts can be included.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "starts_file"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "max_indent"
              },
              {
                "input": "no_indent"
              },
              {
                "input": "concise"
              },
              {
                "input": "dash_len"
              },
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "auto_name"
              },
              {
                "input": "up"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter"
              }
            ],
            "common": [
              {
                "input": "dag"
              },
              {
                "input": "starts_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply starting terms in a file. Additional positional starts can be included. The run wrote hierarchy.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "starts_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "hierarchy.txt"
                  },
                  {
                    "ref": {
                      "input": "max_indent"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_indent"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "concise"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dash_len"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-list",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "starts_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "small",
            "label": "Inspect a small DAG",
            "doc": "Without starting points this release can enumerate a small graph with fewer than 100 entries.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "starts_file"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "auto_name"
              },
              {
                "input": "up"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "no_indent"
              },
              {
                "input": "max_indent"
              },
              {
                "input": "concise"
              },
              {
                "input": "dash_len"
              },
              {
                "input": "all_relations"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter"
              }
            ],
            "common": [
              {
                "input": "dag"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Without starting points this release can enumerate a small graph with fewer than 100 entries. With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-small",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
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
                              "input": "go_ids"
                            }
                          },
                          {
                            "op": "count",
                            "ref": {
                              "input": "go_ids"
                            },
                            "min": 1
                          }
                        ]
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "starts_file"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Hierarchy reports",
            "doc": "One explicitly named or automatically named text report, or both if both options are present.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#hierarchy-mark-file",
      "class": "CommandLineTool",
      "label": "Mark hierarchy nodes using a file",
      "doc": "Read marks from a local GO list and supply retained terms as IDs. Include the start and its path in the restricted hierarchy. Equivalent direct wrapper invocation: taf-goatools wr_hier.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_hier"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "dag",
          "label": "Hierarchy ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--dag",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the parent and child relationships used to print the hierarchy.\nValue: A local ontology file in OBO format.\nIf omitted: Look for go-basic.obo in the working directory.\nConditions: Use an ontology that contains the indicated starting IDs and any desired relationship attributes.\nExample: demo.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--dag"
          }
        },
        {
          "id": "marks_file",
          "label": "Mark specified nodes from a file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--item_marks",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Mark specified nodes using the list in a local text file.\nValue: A readable text file containing GO identifiers.\nIf omitted: No file-based node selection is supplied.\nConditions: Use a path without a literal GO: substring so the native code recognizes it as a file.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--item_marks"
          }
        },
        {
          "id": "filter",
          "label": "Retain only specified nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--include_only",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Retain only specified nodes in the displayed hierarchy.\nValue: List the IDs of the selected nodes in one comma-separated string.\nIf omitted: With annotations the program may derive a default set. Otherwise this selection is unset.\nConditions: For a restricted traversal include starting points and required ancestors. Empty or unrecognized input can fail.\nExample: GO:9000101,GO:9000102",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_only"
          }
        },
        {
          "id": "hier_out",
          "label": "Hierarchy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the hierarchy lines to a named text file.\nValue: One writable relative path.\nIf omitted: Without -o or -f the report appears on stdout.\nConditions: May be combined with -f to write two reports.\nExample: hierarchy.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Hierarchy reports",
          "doc": "One explicitly named or automatically named text report, or both if both options are present.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The node selection options each accept either one comma-separated argument or a file. Choose the hierarchy form for the types of your two selections.",
          "Native options not bound in this form: -i, -f, --up, --gaf, --gene2go, --taxid, --no_indent, --max_indent, --concise, --dash_len, -r/--relationship. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "wr_hier.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "go_ids"
              },
              {
                "input": "dag"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter"
              },
              {
                "input": "hier_out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "marks",
            "label": "Read marks from a file",
            "doc": "Stage a marker list and give the retained GO IDs as one comma-separated argument.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dag"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "go_ids"
              }
            ],
            "common": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage a marker list and give the retained GO IDs as one comma-separated argument. The run wrote marks.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "marks_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter"
                    },
                    "value": "GO:9000101,GO:9000102,GO:9000100,GO:0008150"
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "marks.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-marks",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "marks_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filter"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Hierarchy reports",
            "doc": "One explicitly named or automatically named text report, or both if both options are present.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#hierarchy-filter-file",
      "class": "CommandLineTool",
      "label": "Limit a hierarchy using a file",
      "doc": "Supply the retained nodes as a file and specify the marks as comma-separated identifiers. Equivalent direct wrapper invocation: taf-goatools wr_hier.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_hier"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "dag",
          "label": "Hierarchy ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--dag",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the parent and child relationships used to print the hierarchy.\nValue: A local ontology file in OBO format.\nIf omitted: Look for go-basic.obo in the working directory.\nConditions: Use an ontology that contains the indicated starting IDs and any desired relationship attributes.\nExample: demo.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--dag"
          }
        },
        {
          "id": "marks",
          "label": "Mark specified nodes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--item_marks",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Mark specified nodes in the displayed hierarchy.\nValue: List the IDs of the selected nodes in one comma-separated string.\nIf omitted: With annotations the program may derive a default set. Otherwise this selection is unset.\nConditions: For a restricted traversal include starting points and required ancestors. Empty or unrecognized input can fail.\nExample: GO:9000101,GO:9000102",
          "taffish:cli": {
            "origin": "local",
            "long": "--item_marks"
          }
        },
        {
          "id": "filter_file",
          "label": "Retain only specified nodes from a file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--include_only",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Retain only specified nodes using the list in a local text file.\nValue: A readable text file containing GO identifiers.\nIf omitted: No file-based node selection is supplied.\nConditions: Use a path without a literal GO: substring so the native code recognizes it as a file.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_only"
          }
        },
        {
          "id": "hier_out",
          "label": "Hierarchy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the hierarchy lines to a named text file.\nValue: One writable relative path.\nIf omitted: Without -o or -f the report appears on stdout.\nConditions: May be combined with -f to write two reports.\nExample: hierarchy.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Hierarchy reports",
          "doc": "One explicitly named or automatically named text report, or both if both options are present.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The node selection options each accept either one comma-separated argument or a file. Choose the hierarchy form for the types of your two selections.",
          "Native options not bound in this form: -i, -f, --up, --gaf, --gene2go, --taxid, --no_indent, --max_indent, --concise, --dash_len, -r/--relationship. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "wr_hier.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "go_ids"
              },
              {
                "input": "dag"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter_file"
              },
              {
                "input": "hier_out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "filter",
            "label": "Read the nodes to retain",
            "doc": "Stage the file of retained nodes, including the starting term and connecting ancestors.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dag"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter_file"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "go_ids"
              }
            ],
            "common": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "marks"
              },
              {
                "input": "filter_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage the file of retained nodes, including the starting term and connecting ancestors. The run wrote mixed.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "marks"
                    },
                    "value": "GO:9000101,GO:9000102"
                  },
                  {
                    "ref": {
                      "input": "filter_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reachable.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "mixed.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-filter",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "marks"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filter_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Hierarchy reports",
            "doc": "One explicitly named or automatically named text report, or both if both options are present.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#hierarchy-two-files",
      "class": "CommandLineTool",
      "label": "Read hierarchy marks and retained nodes from two files",
      "doc": "Read the marker terms and the traversal filter from separate local files. Equivalent direct wrapper invocation: taf-goatools wr_hier.py. Supply that script in place of the dispatcher and subcommand.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_hier"
      ],
      "inputs": [
        {
          "id": "go_ids",
          "label": "GO identifiers",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select source terms from the ontology in the supplied positional arguments.\nValue: One GO:NNNNNNN identifier per word. Recognized namespace abbreviations include BP, MF and CC.\nIf omitted: The source selection then depends on a file, a name query, or the command's documented small-graph fallback.\nConditions: Use terms present in the graph. For go_plot an ID may be immediately followed by a six-digit #RRGGBB color.\nExample: GO:9000101 followed by GO:9000102"
        },
        {
          "id": "dag",
          "label": "Hierarchy ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--dag",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load the parent and child relationships used to print the hierarchy.\nValue: A local ontology file in OBO format.\nIf omitted: Look for go-basic.obo in the working directory.\nConditions: Use an ontology that contains the indicated starting IDs and any desired relationship attributes.\nExample: demo.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--dag"
          }
        },
        {
          "id": "marks_file",
          "label": "Mark specified nodes from a file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--item_marks",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Mark specified nodes using the list in a local text file.\nValue: A readable text file containing GO identifiers.\nIf omitted: No file-based node selection is supplied.\nConditions: Use a path without a literal GO: substring so the native code recognizes it as a file.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--item_marks"
          }
        },
        {
          "id": "filter_file",
          "label": "Retain only specified nodes from a file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--include_only",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Retain only specified nodes using the list in a local text file.\nValue: A readable text file containing GO identifiers.\nIf omitted: No file-based node selection is supplied.\nConditions: Use a path without a literal GO: substring so the native code recognizes it as a file.\nExample: group A.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--include_only"
          }
        },
        {
          "id": "hier_out",
          "label": "Hierarchy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the hierarchy lines to a named text file.\nValue: One writable relative path.\nIf omitted: Without -o or -f the report appears on stdout.\nConditions: May be combined with -f to write two reports.\nExample: hierarchy.txt",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Hierarchy reports",
          "doc": "One explicitly named or automatically named text report, or both if both options are present.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The node selection options each accept either one comma-separated argument or a file. Choose the hierarchy form for the types of your two selections.",
          "Native options not bound in this form: -i, -f, --up, --gaf, --gene2go, --taxid, --no_indent, --max_indent, --concise, --dash_len, -r/--relationship. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "wr_hier.py"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "go_ids"
              },
              {
                "input": "dag"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter_file"
              },
              {
                "input": "hier_out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "files",
            "label": "Use two selection files",
            "doc": "Supply one file for the marked nodes and a second file including the reachable nodes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "dag"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter_file"
              },
              {
                "input": "hier_out"
              },
              {
                "input": "go_ids"
              }
            ],
            "common": [
              {
                "input": "dag"
              },
              {
                "input": "go_ids"
              },
              {
                "input": "marks_file"
              },
              {
                "input": "filter_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one file for the marked nodes and a second file including the reachable nodes. The run wrote files.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "dag"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "marks_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "filter_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "reachable.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "hier_out"
                    },
                    "value": "files.txt"
                  },
                  {
                    "ref": {
                      "input": "go_ids"
                    },
                    "value": [
                      "GO:0008150"
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-files",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "dag"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "go_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "go_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "marks_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "filter_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "With no named destination the hierarchy follows the graph-loading output. Otherwise stdout reports each file written.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Hierarchy reports",
            "doc": "One explicitly named or automatically named text report, or both if both options are present.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_hierarchy.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#new-sections",
      "class": "CommandLineTool",
      "label": "Create section templates and grouped GO lists",
      "doc": "Select GO identifiers, a full ontology and a slim. In a fresh working directory the command writes initial headers, current headers and a member list.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_sections"
      ],
      "inputs": [
        {
          "id": "section_gos",
          "label": "GO terms to group",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the user terms placed into section headers and member lists.\nValue: A single text file containing GO identifiers.\nIf omitted: For a DAG below 200 lookup records the command can select leaf terms.\nConditions: Supply a local OBO and slim for offline work. Larger graphs need explicit terms.\nExample: group A.txt"
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "slims",
          "label": "Grouping slim ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--slims",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose ontology terms to use as grouping headers.\nValue: A local GO slim OBO file.\nIf omitted: The grouping code looks for goslim_generic.obo and may attempt to obtain it if missing.\nConditions: Slim terms used as headers must also occur in the full graph. Supply the resource for offline runs.\nExample: slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--slims"
          }
        },
        {
          "id": "section_result",
          "label": "Updated section headers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ofile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting grouping headers and ontology version information.\nValue: A writable text filename.\nIf omitted: Write sections.txt.\nConditions: Keep the destination separate from an existing header file if you want to preserve it.\nExample: updated.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ofile",
            "short": "-o"
          }
        },
        {
          "id": "section_members",
          "label": "Grouped GO terms",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save group membership and annotated GO rows as text.\nValue: A writable text filename.\nIf omitted: Write grouped_gos.txt.\nConditions: Use a destination distinct from the header or Python outputs.\nExample: members.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txt"
          }
        },
        {
          "id": "section_python",
          "label": "Python sections list",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--py",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the sections list as a Python data module.\nValue: A writable Python filename.\nIf omitted: Do not write a Python module.\nConditions: The example uses an existing sections input and inspects the generated SECTIONS assignment.\nExample: groups.py",
          "taffish:cli": {
            "origin": "local",
            "long": "--py"
          }
        },
        {
          "id": "gaf",
          "label": "GAF annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--gaf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read gene-to-term evidence for counts and annotation-dependent labels.\nValue: A readable Gene Association Format file.\nIf omitted: No GAF-derived annotation counts are loaded.\nConditions: Use a single annotation source for an unambiguous report and IDs that match the ontology.\nExample: annotations.gaf",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaf"
          }
        },
        {
          "id": "gene2go",
          "label": "NCBI gene2go annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--gene2go",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxon-specific mappings from NCBI Gene identifiers to GO terms.\nValue: An NCBI gene2go table with taxon, GeneID, GO ID, evidence and category columns.\nIf omitted: No gene2go annotations are used.\nConditions: Choose the intended taxon and an ontology containing the table's terms. go_plot checks for an explicit --taxid.\nExample: gene2go with taxon 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2go"
          }
        },
        {
          "id": "stat_taxon",
          "label": "Annotation taxon",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Select the organism when reading an NCBI gene2go table.\nValue: An integer NCBI taxonomy identifier.\nIf omitted: For compare_gos, wr_hier and wr_sections the gene2go reader selects human (9606). go_plot rejects gene2go without an explicit taxon.\nConditions: Used with --gene2go. The fixture includes a second species to distinguish the selection.\nExample: 9606 selects the human example records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        },
        {
          "id": "section_initial",
          "label": "New initial template",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ifile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the path for an initial section template created by the command.\nValue: A new working-directory-relative text filename.\nIf omitted: Use sections_in.txt, reading it if it already exists.\nConditions: This form assumes the chosen path does not exist. An existing file is interpreted as an input by GOATOOLS.\nExample: initial.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ifile",
            "short": "-i"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Group headers, members and optional Python data",
          "doc": "The header list and grouped member list, plus an initial template if its path is new. --py adds a Python module.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt",
              "*.py",
              "*/*.py"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The parser accepts --xlsx but the implementation writes no spreadsheet for this command.",
          "Native options not bound in this form: --xlsx. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt, py. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "section_gos"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              },
              {
                "input": "section_python"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "section_initial"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "selected",
            "label": "Group a selected GO list",
            "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_gos"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              },
              {
                "input": "section_python"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "section_initial"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_gos"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote grouped_gos.txt, sections.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-new-names",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote initial.txt, items.txt, saved.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "section_initial"
                    },
                    "value": "initial.txt"
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "saved.txt"
                  },
                  {
                    "ref": {
                      "input": "section_members"
                    },
                    "value": "items.txt"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-gaf",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote gaf.txt, grouped_gos.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gaf"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gaf"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "gaf.txt"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group B.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-gene2go",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote genes.txt, grouped_gos.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "stat_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "genes.txt"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group B.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-default-annotation-taxon",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote genes.txt, grouped_gos.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "genes.txt"
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group B.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-new-python",
                "doc": "Place terms under section headers and inspect the current headers and member list. An optional Python file contains the resulting groups. The run wrote grouped_gos.txt, initial.py, sections.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_python"
                    },
                    "value": "initial.py"
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-selected",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "section_gos"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "small",
            "label": "Group the leaves of a small ontology",
            "doc": "Omit the GO list for a small DAG. Read the resulting headers and groups.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_gos"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              },
              {
                "input": "section_python"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "section_initial"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Omit the GO list for a small DAG. Read the resulting headers and groups. The run wrote grouped_gos.txt, sections.txt, sections_in.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-small",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "section_gos"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Group headers, members and optional Python data",
            "doc": "The header list and grouped member list, plus an initial template if its path is new. --py adds a Python module.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
      "id": "#update-sections",
      "class": "CommandLineTool",
      "label": "Update groups from a pre-existing sections file",
      "doc": "Stage the existing headers as a read-only file and choose distinct writable destinations for the new headers, member list and optional Python module.",
      "baseCommand": [
        "taf-goatools",
        "goatools",
        "wr_sections"
      ],
      "inputs": [
        {
          "id": "section_gos",
          "label": "GO terms to group",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Select the user terms placed into section headers and member lists.\nValue: A single text file containing GO identifiers.\nIf omitted: For a DAG below 200 lookup records the command can select leaf terms.\nConditions: Supply a local OBO and slim for offline work. Larger graphs need explicit terms.\nExample: group A.txt"
        },
        {
          "id": "obo",
          "label": "Gene Ontology graph",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--obo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Load GO identifiers, names and parent edges from this ontology.\nValue: A readable GO OBO file.\nIf omitted: The program looks for go-basic.obo in its working directory.\nConditions: Use a graph containing the queried terms and any slim or annotation IDs used by the task.\nExample: demo.obo contains the example terms.",
          "taffish:cli": {
            "origin": "local",
            "long": "--obo"
          }
        },
        {
          "id": "slims",
          "label": "Grouping slim ontology",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--slims",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose ontology terms to use as grouping headers.\nValue: A local GO slim OBO file.\nIf omitted: The grouping code looks for goslim_generic.obo and may attempt to obtain it if missing.\nConditions: Slim terms used as headers must also occur in the full graph. Supply the resource for offline runs.\nExample: slim.obo",
          "taffish:cli": {
            "origin": "local",
            "long": "--slims"
          }
        },
        {
          "id": "section_result",
          "label": "Updated section headers",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--ofile",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the resulting grouping headers and ontology version information.\nValue: A writable text filename.\nIf omitted: Write sections.txt.\nConditions: Keep the destination separate from an existing header file if you want to preserve it.\nExample: updated.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ofile",
            "short": "-o"
          }
        },
        {
          "id": "section_members",
          "label": "Grouped GO terms",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--txt",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save group membership and annotated GO rows as text.\nValue: A writable text filename.\nIf omitted: Write grouped_gos.txt.\nConditions: Use a destination distinct from the header or Python outputs.\nExample: members.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--txt"
          }
        },
        {
          "id": "section_python",
          "label": "Python sections list",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--py",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the sections list as a Python data module.\nValue: A writable Python filename.\nIf omitted: Do not write a Python module.\nConditions: The example uses an existing sections input and inspects the generated SECTIONS assignment.\nExample: groups.py",
          "taffish:cli": {
            "origin": "local",
            "long": "--py"
          }
        },
        {
          "id": "gaf",
          "label": "GAF annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 7,
            "prefix": "--gaf",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read gene-to-term evidence for counts and annotation-dependent labels.\nValue: A readable Gene Association Format file.\nIf omitted: No GAF-derived annotation counts are loaded.\nConditions: Use a single annotation source for an unambiguous report and IDs that match the ontology.\nExample: annotations.gaf",
          "taffish:cli": {
            "origin": "local",
            "long": "--gaf"
          }
        },
        {
          "id": "gene2go",
          "label": "NCBI gene2go annotations",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "--gene2go",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read taxon-specific mappings from NCBI Gene identifiers to GO terms.\nValue: An NCBI gene2go table with taxon, GeneID, GO ID, evidence and category columns.\nIf omitted: No gene2go annotations are used.\nConditions: Choose the intended taxon and an ontology containing the table's terms. go_plot checks for an explicit --taxid.\nExample: gene2go with taxon 9606",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2go"
          }
        },
        {
          "id": "stat_taxon",
          "label": "Annotation taxon",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--taxid"
          },
          "doc": "Purpose: Select the organism when reading an NCBI gene2go table.\nValue: An integer NCBI taxonomy identifier.\nIf omitted: For compare_gos, wr_hier and wr_sections the gene2go reader selects human (9606). go_plot rejects gene2go without an explicit taxon.\nConditions: Used with --gene2go. The fixture includes a second species to distinguish the selection.\nExample: 9606 selects the human example records.",
          "taffish:cli": {
            "origin": "local",
            "long": "--taxid"
          }
        },
        {
          "id": "section_existing",
          "label": "Existing header definitions",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--ifile",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read and preserve an existing section header list as input.\nValue: An existing GOATOOLS section text file.\nIf omitted: Look for sections_in.txt; if it does not exist native code creates it.\nConditions: Use separate names for updated headers and members so the output cannot clobber this input.\nExample: sections.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ifile",
            "short": "-i"
          }
        }
      ],
      "stdout": ".goatools.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members.",
          "outputBinding": {
            "glob": ".goatools.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
          "outputBinding": {
            "glob": ".goatools.stderr"
          }
        },
        {
          "id": "products",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Group headers, members and optional Python data",
          "doc": "The header list and grouped member list, plus an initial template if its path is new. --py adds a Python module.",
          "outputBinding": {
            "glob": [
              "*.txt",
              "*/*.txt",
              "*.py",
              "*/*.py"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Supply named input files or arguments. These forms do not read stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The parser accepts --xlsx but the implementation writes no spreadsheet for this command.",
          "Native options not bound in this form: --xlsx. Look at the other forms or the named release limitations."
        ],
        "missingOutputs": [
          "CWL collects these suffixes in the working directory and one child directory: txt, py. Other suffixes, hidden files, and deeper or external paths require separate retrieval. Both process streams are captured."
        ],
        "basis": "Tagged launcher and fixed release contents. The stated coverage applies to this process."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf"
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
                "input": "section_gos"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              },
              {
                "input": "section_python"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              },
              {
                "input": "section_existing"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "update",
            "label": "Read an existing section file",
            "doc": "Preserve the input file and write the revised group definitions and their members.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "section_existing"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              },
              {
                "input": "section_python"
              },
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_gos"
              },
              {
                "input": "gaf"
              },
              {
                "input": "gene2go"
              },
              {
                "input": "stat_taxon"
              }
            ],
            "common": [
              {
                "input": "obo"
              },
              {
                "input": "slims"
              },
              {
                "input": "section_existing"
              },
              {
                "input": "section_gos"
              },
              {
                "input": "section_result"
              },
              {
                "input": "section_members"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Preserve the input file and write the revised group definitions and their members. The run wrote groups.py, members.txt, updated.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "section_existing"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "updated.txt"
                  },
                  {
                    "ref": {
                      "input": "section_members"
                    },
                    "value": "members.txt"
                  },
                  {
                    "ref": {
                      "input": "section_python"
                    },
                    "value": "groups.py"
                  },
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-existing-annotated",
                "doc": "Preserve the input file and write the revised group definitions and their members. The run wrote list.txt, new.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_existing"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "gaf"
                    },
                    "value": {
                      "class": "File",
                      "location": "annotations.gaf"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "new.txt"
                  },
                  {
                    "ref": {
                      "input": "section_members"
                    },
                    "value": "list.txt"
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              },
              {
                "key": "sections-existing-taxid",
                "doc": "Preserve the input file and write the revised group definitions and their members. The run wrote list.txt, new.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "obo"
                    },
                    "value": {
                      "class": "File",
                      "location": "demo.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "slims"
                    },
                    "value": {
                      "class": "File",
                      "location": "slim.obo"
                    }
                  },
                  {
                    "ref": {
                      "input": "section_existing"
                    },
                    "value": {
                      "class": "File",
                      "location": "sections.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "gene2go"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene2go"
                    }
                  },
                  {
                    "ref": {
                      "input": "stat_taxon"
                    },
                    "value": 9606
                  },
                  {
                    "ref": {
                      "input": "section_result"
                    },
                    "value": "new.txt"
                  },
                  {
                    "ref": {
                      "input": "section_members"
                    },
                    "value": "list.txt"
                  },
                  {
                    "ref": {
                      "input": "section_gos"
                    },
                    "value": {
                      "class": "File",
                      "location": "group A.txt"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-update",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "obo"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "slims"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "section_existing"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "section_gos"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "section_result"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "section_members"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
                  "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "products"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout reports ontology versions, list sizes and written destinations. The generated text files contain headers and group members.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect diagnostics and exit status. The lack of errors alone does not verify a data product.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ]
          },
          {
            "key": "products",
            "label": "Group headers, members and optional Python data",
            "doc": "The header list and grouped member list, plus an initial template if its path is new. --py adds a Python module.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/source/upstream/goatools/cli/wr_sections.py",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/help-01/parser-actions.json",
              "../../../../../../logs/bio/tools/goatools/1.6.5-r1/rev-1/readback-03/result.json"
            ],
            "output": "products"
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
      "stderr": ".goatools.stderr",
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
