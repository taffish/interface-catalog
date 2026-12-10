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
  "taffish:entryBasis": "The pinned CLI has 24 top-level commands and 27 leaf tasks after expanding 8cube and cbio. The data forms cover 19 native tasks. Help for cbio search, cellxgene, setup and gpt is query-only. Other unmodeled tasks and optional providers have no data forms here. The r2 package also contains a separate resource-management helper, recorded in the packaging inventory. The gget wrapper runs an explicit gget command. Programs installed alongside it have their own interfaces.",
  "taffish:app": {
    "repository": "https://github.com/taffish/gget",
    "name": "gget",
    "version": "0.30.8-r2",
    "command": "taf-gget"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a gget task",
      "doc": "Choose local alignment or cached-table analysis, molecular annotation, an expression query or a package report.",
      "baseCommand": [
        "taf-gget",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the tagged TAFFISH package guide on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "This host-side query needs no sample or network.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the tagged TAFFISH package guide on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This host-side query needs no sample or network."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "#bare-menu",
            "#cube-help",
            "#cbio-help",
            "#cbio-search-help",
            "#cellxgene-help",
            "#setup-help",
            "#gpt-help",
            "#align-file",
            "#align-literals",
            "#match-files",
            "#match-literals",
            "#match-literals-to-file",
            "#match-file-to-literals",
            "#list-reference-species",
            "#reference-links",
            "#find-ensembl",
            "#gene-records",
            "#gene-sequences",
            "#expression-atlas",
            "#expression-calls",
            "#cube-specificity",
            "#cube-block",
            "#cube-expression",
            "#structure-record",
            "#gene-set-enrichment",
            "#target-records",
            "#protein-records",
            "#search-local-cosmic",
            "#study-heatmap",
            "#blast-file",
            "#blast-literal",
            "#blat-file",
            "#blat-literal"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a gget task",
            "doc": "Choose local alignment or cached-table analysis, molecular annotation, an expression query or a package report.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the tagged TAFFISH package guide on stdout. This host-side query needs no sample or network.",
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
            "doc": "Read the tagged TAFFISH package guide on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This host-side query needs no sample or network.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the package version",
      "doc": "Identify the full TAFFISH package revision.",
      "baseCommand": [
        "taf-gget",
        "--version"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the wrapper version on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data are required.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the wrapper version on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data are required."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the package version",
            "doc": "Identify the full TAFFISH package revision.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the wrapper version on stdout. No data are required.",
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
            "doc": "Read the wrapper version on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data are required.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/host---version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the wrapped gget command",
      "doc": "Inspect how this wrapper selects the gget executable for an Ensembl search help query.",
      "baseCommand": [
        "taf-gget",
        "--compile",
        "gget",
        "search",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the generated runtime command on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The preview compiles the command without running the search.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the generated runtime command on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The preview compiles the command without running the search."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Preview the wrapped gget command",
            "doc": "Inspect how this wrapper selects the gget executable for an Ensembl search help query.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/docker/explicit-search-help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the generated runtime command on stdout. The preview compiles the command without running the search.",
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
            "doc": "Read the generated runtime command on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/docker/explicit-search-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The preview compiles the command without running the search.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/wrapper-01/docker/explicit-search-help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#native-menu",
      "class": "CommandLineTool",
      "label": "Read the gget command menu",
      "doc": "Inspect the native command list.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the menu on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data are required.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the menu on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data are required."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the gget command menu",
            "doc": "Inspect the native command list.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/global-help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the menu on stdout. No data are required.",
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
            "doc": "Read the menu on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/global-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data are required.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/global-help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Read the upstream gget version",
      "doc": "Identify the software in this image.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "--version"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read gget version 0.30.8 on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data are required.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read gget version 0.30.8 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data are required."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the upstream gget version",
            "doc": "Identify the software in this image.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read gget version 0.30.8 on stdout. No data are required.",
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
            "doc": "Read gget version 0.30.8 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data are required.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#bare-menu",
      "class": "CommandLineTool",
      "label": "Read the no-argument usage",
      "doc": "Inspect how the native CLI responds without a module.",
      "baseCommand": [
        "taf-gget",
        "gget"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout is empty.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Read the usage on stderr. The observed exit status is zero.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the usage on stderr. The observed exit status is zero."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read the no-argument usage",
            "doc": "Inspect how the native CLI responds without a module.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/no-args/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Stdout is empty. Read the usage on stderr. The observed exit status is zero.",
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
            "doc": "Stdout is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/no-args/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the usage on stderr. The observed exit status is zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-help-01/no-args/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#cube-help",
      "class": "CommandLineTool",
      "label": "Read gget 8cube help",
      "doc": "Read this group's subcommand names.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "8cube",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget 8cube help",
            "doc": "Read this group's subcommand names.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#cbio-help",
      "class": "CommandLineTool",
      "label": "Read gget cbio help",
      "doc": "Read this group's subcommand names.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "cbio",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget cbio help",
            "doc": "Read this group's subcommand names.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#cbio-search-help",
      "class": "CommandLineTool",
      "label": "Read gget cbio search help",
      "doc": "The packaged runtime lacks bravado. Its study-search call can return an empty list with a dependency diagnostic.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "cbio",
        "search",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget cbio search help",
            "doc": "The packaged runtime lacks bravado. Its study-search call can return an empty list with a dependency diagnostic.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-search/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-search/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-search/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#cellxgene-help",
      "class": "CommandLineTool",
      "label": "Read gget cellxgene help",
      "doc": "The packaged runtime lacks cellxgene_census. An observed query produced a diagnostic and no result file.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "cellxgene",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget cellxgene help",
            "doc": "The packaged runtime lacks cellxgene_census. An observed query produced a diagnostic and no result file.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cellxgene/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cellxgene/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cellxgene/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#setup-help",
      "class": "CommandLineTool",
      "label": "Read gget setup help",
      "doc": "Read dependency setup help. This query changes no installed packages.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "setup",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget setup help",
            "doc": "Read dependency setup help. This query changes no installed packages.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/setup/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/setup/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/setup/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#gpt-help",
      "class": "CommandLineTool",
      "label": "Read gget gpt help",
      "doc": "This authenticated optional service is represented by a help query only.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "gpt",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the module's CLI usage and options on stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "No data or account are required for help.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read the module's CLI usage and options on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No data or account are required for help."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf"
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
            "label": "Read gget gpt help",
            "doc": "This authenticated optional service is represented by a help query only.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "context": {
              "stdin": "unused",
              "doc": "Read the report without data input."
            },
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/gpt/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the module's CLI usage and options on stdout. No data or account are required for help.",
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
            "doc": "Read the module's CLI usage and options on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/gpt/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No data or account are required for help.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/gpt/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "A fixed query needs no variable arguments and exposes both output streams."
        }
      },
      "stderr": ".gget.stderr"
    },
    {
      "id": "#align-file",
      "class": "CommandLineTool",
      "label": "Align FASTA records",
      "doc": "Use gget's MUSCLE integration for multiple alignment of sequences of the same type. A FASTA retains the submitted headers. Direct sequence strings receive generated identifiers.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "muscle"
      ],
      "inputs": [
        {
          "id": "fasta",
          "label": "Sequence alignment input",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the sequences to align and preserve their FASTA identifiers.\nValue: One nucleotide or amino acid FASTA file.\nIf omitted: This task requires a named FASTA.\nConditions: Use a basename containing a dot. Gget uses its own path-versus-literal test. A named output preserves FASTA format.\nExample: two proteins.fa"
        },
        {
          "id": "super5",
          "label": "Super5 alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s5"
          },
          "doc": "Purpose: Choose MUSCLE's Super5 procedure for a larger alignment.\nValue: A switch taking no value.\nIf omitted: Gget selects the ordinary MUSCLE alignment procedure.\nConditions: Use a writable destination for a named alignment. This package checks whether the bundled binary is executable before trying to change permissions.\nExample: Enable to request fast.afa for the supplied FASTA.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s5",
            "long": "--super5"
          }
        },
        {
          "id": "aligned",
          "label": "Aligned FASTA destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the aligned sequences and their identifiers as a file.\nValue: An output filename, optionally in a relative subdirectory.\nIf omitted: Print the colored alignment to stdout.\nConditions: Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file.\nExample: aligned set.afa",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_aligned",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Aligned FASTA destination",
          "doc": "Save the aligned sequences and their identifiers as a file. Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file. CWL collects the named formats in the working directory or one child: afa, aln, fa, fasta.",
          "outputBinding": {
            "glob": [
              "*.afa",
              "*/*.afa",
              "*.aln",
              "*/*.aln",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -fa/--fasta."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "fasta"
              },
              {
                "input": "super5"
              },
              {
                "input": "aligned"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-fasta",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "fasta"
              }
            },
            "doc": "This task requires a named FASTA.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "display",
            "label": "Display an alignment in the terminal",
            "doc": "Read the colored rows on stdout. Use a named file when another tool needs FASTA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "quiet"
              },
              {
                "input": "super5"
              },
              {
                "input": "aligned"
              }
            ],
            "common": [
              {
                "input": "fasta"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the colored rows on stdout. Use a named file when another tool needs FASTA. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotides.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-display",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "aligned"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-stdout/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-aligned"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-stdout/result.json"
            ]
          },
          {
            "key": "save",
            "label": "Write an aligned FASTA file",
            "doc": "Supply a writable destination. Sequence identifiers remain associated with their aligned residues.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "fasta"
              },
              {
                "input": "aligned"
              },
              {
                "input": "quiet"
              },
              {
                "input": "super5"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "aligned"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a writable destination. Sequence identifiers remain associated with their aligned residues. Read aligned set.afa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "two proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "aligned"
                    },
                    "value": "aligned set.afa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "muscle-fast",
                "doc": "Supply a writable destination. Sequence identifiers remain associated with their aligned residues. Read fast.afa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "fasta"
                    },
                    "value": {
                      "class": "File",
                      "location": "two proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "super5"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "aligned"
                    },
                    "value": "fast.afa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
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
                        "input": "aligned"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-fast/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-aligned"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-fast/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          },
          {
            "key": "named-aligned",
            "label": "Aligned FASTA destination",
            "doc": "Save the aligned sequences and their identifiers as a file. Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file. CWL collects the named formats in the working directory or one child: afa, aln, fa, fasta.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "aligned"
              }
            },
            "output": "result_aligned"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#align-literals",
      "class": "CommandLineTool",
      "label": "Align literal sequences",
      "doc": "Use gget's MUSCLE integration for multiple alignment of sequences of the same type. A FASTA retains the submitted headers. Direct sequence strings receive generated identifiers.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "muscle"
      ],
      "inputs": [
        {
          "id": "sequences",
          "label": "Literal sequences",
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
          "doc": "Purpose: Give the sequences directly in input order for alignment.\nValue: One sequence string per argument, all in the same alphabet.\nIf omitted: This input form needs a nonempty list.\nConditions: Gget assigns sequence identifiers. A single sequence with a dot can be interpreted as a path. For real headers use the FASTA input form.\nExample: Use two different short strings such as ACGTACGT and ACGTTCGT."
        },
        {
          "id": "super5",
          "label": "Super5 alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-s5"
          },
          "doc": "Purpose: Choose MUSCLE's Super5 procedure for a larger alignment.\nValue: A switch taking no value.\nIf omitted: Gget selects the ordinary MUSCLE alignment procedure.\nConditions: Use a writable destination for a named alignment. This package checks whether the bundled binary is executable before trying to change permissions.\nExample: Enable to request fast.afa for the supplied FASTA.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s5",
            "long": "--super5"
          }
        },
        {
          "id": "aligned",
          "label": "Aligned FASTA destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save the aligned sequences and their identifiers as a file.\nValue: An output filename, optionally in a relative subdirectory.\nIf omitted: Print the colored alignment to stdout.\nConditions: Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file.\nExample: aligned set.afa",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_aligned",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Aligned FASTA destination",
          "doc": "Save the aligned sequences and their identifiers as a file. Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file. CWL collects the named formats in the working directory or one child: afa, aln, fa, fasta.",
          "outputBinding": {
            "glob": [
              "*.afa",
              "*/*.afa",
              "*.aln",
              "*/*.aln",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -fa/--fasta."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "super5"
              },
              {
                "input": "aligned"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-sequences",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "sequences"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "sequences"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This input form needs a nonempty list.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "display",
            "label": "Display an alignment in the terminal",
            "doc": "Read the colored rows on stdout. Use a named file when another tool needs FASTA.",
            "kind": "analysis",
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
                "input": "quiet"
              },
              {
                "input": "super5"
              },
              {
                "input": "aligned"
              }
            ],
            "common": [
              {
                "input": "sequences"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the colored rows on stdout. Use a named file when another tool needs FASTA. Inspect stdout and diagnostics.",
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
                      "AGCTACGTCGATCAAGTACGTCGATTCGGATAGCTCGATGACCT",
                      "AGCTACGTCGATCATACGTCGATTCGGATAGCTCGATGACCT"
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-display",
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
                            "input": "sequences"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "sequences"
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
                          "input": "aligned"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-literal-stdout/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-aligned"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-literal-stdout/result.json"
            ]
          },
          {
            "key": "save",
            "label": "Write an aligned FASTA file",
            "doc": "Supply a writable destination. Sequence identifiers remain associated with their aligned residues.",
            "kind": "analysis",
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
                "input": "aligned"
              },
              {
                "input": "quiet"
              },
              {
                "input": "super5"
              }
            ],
            "common": [
              {
                "input": "sequences"
              },
              {
                "input": "aligned"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a writable destination. Sequence identifiers remain associated with their aligned residues. Read literal.afa.",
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
                      "AGCTACGTCGATCAAGTACGTCGATTCGGATAGCTCGATGACCT",
                      "AGCTACGTCGATCATACGTCGATTCGGATAGCTCGATGACCT"
                    ]
                  },
                  {
                    "ref": {
                      "input": "aligned"
                    },
                    "value": "literal.afa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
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
                            "input": "sequences"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "sequences"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "aligned"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-literal/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-aligned"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/muscle-literal/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Without an output filename stdout contains a colorized alignment with terminal escape codes. A named FASTA is the interoperable result. Progress may still appear on stderr in quiet mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "MUSCLE progress is written to stderr. With this package, a read-only container root and writable output directory produced the same named alignment as a writable root.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ]
          },
          {
            "key": "named-aligned",
            "label": "Aligned FASTA destination",
            "doc": "Save the aligned sequences and their identifiers as a file. Gget makes missing parent directories. Select a separate writable path. The output can replace an existing file. CWL collects the named formats in the working directory or one child: afa, aln, fa, fasta.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_muscle.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/muscle/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/package/docker/Dockerfile",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/readonly-01/muscle-file/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "aligned"
              }
            },
            "output": "result_aligned"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#match-files",
      "class": "CommandLineTool",
      "label": "Search a query FASTA against a reference FASTA",
      "doc": "Use gget diamond to compare query records to a local reference protein set. A reference FASTA keeps its IDs. Inline references are labeled by position.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "diamond"
      ],
      "inputs": [
        {
          "id": "query_file",
          "label": "Query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read query records for comparison to the reference protein set.\nValue: One FASTA containing the query protein or nucleotide records.\nIf omitted: A file is required in this form.\nConditions: Use a filename containing a dot. Use the translated setting for nucleotide queries against proteins.\nExample: query.fa"
        },
        {
          "id": "reference_file",
          "label": "Protein reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Index a local set of proteins and search it using the supplied query.\nValue: One named protein FASTA.\nIf omitted: This form requires a reference.\nConditions: The reference is read during the run even when a database output prefix is supplied.\nExample: ref proteins.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-ref",
            "long": "--reference"
          }
        },
        {
          "id": "translated",
          "label": "Translate the nucleotide query",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-x"
          },
          "doc": "Purpose: Compare translations of the nucleotide query with the reference proteins.\nValue: A switch taking no value.\nIf omitted: Gget searches protein query against protein reference.\nConditions: Use this for a nucleotide query and a protein reference. Query and subject coordinate units then differ.\nExample: Enable with translated.fa and ref proteins.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-x",
            "long": "--translated"
          }
        },
        {
          "id": "db_prefix",
          "label": "Database output prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep the database created from the reference proteins.\nValue: A writable output prefix, for example retained.\nIf omitted: With a result directory gget puts DIAMOND_db.dmnd there. With neither option the temporary database is deleted.\nConditions: The native binary normally appends .dmnd. This is a new database name, not an existing index input.\nExample: retained",
          "taffish:cli": {
            "origin": "local",
            "short": "-db",
            "long": "--diamond_db"
          }
        },
        {
          "id": "diamond_dir",
          "label": "Alignment result directory",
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
          "doc": "Purpose: Keep the raw tabular hits, formatted report and default reference database together.\nValue: A writable directory name.\nIf omitted: The report follows the helper-version line on stdout. Temporary files are removed.\nConditions: Gget creates this directory. Its JSON or CSV report is machine-readable without the stdout version line.\nExample: alignments",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "sensitivity",
          "label": "DIAMOND sensitivity",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fast",
                "mid-sensitive",
                "sensitive",
                "more-sensitive",
                "very-sensitive",
                "ultra-sensitive"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-s"
          },
          "doc": "Purpose: Select the native sensitivity preset.\nValue: fast prioritizes speed. Other presets increase search sensitivity through ultra-sensitive.\nIf omitted: The package selects very-sensitive.\nConditions: This option changes the search, not the result format. Keep the same preset when comparing runs.\nExample: Choose sensitive for the named output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--sensitivity"
          }
        },
        {
          "id": "threads",
          "label": "Alignment threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker-thread count for the bundled DIAMOND search.\nValue: An integer thread count.\nIf omitted: The upstream default is one.\nConditions: Any effective limit also depends on the resources assigned to the container.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_diamond_dir",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Alignment result directory",
          "doc": "Keep the raw tabular hits, formatted report and default reference database together. Gget creates this directory. Its JSON or CSV report is machine-readable without the stdout version line. CWL returns the individual tables and database from one immediate results directory.",
          "outputBinding": {
            "glob": [
              "*/DIAMOND_results.tsv",
              "*/DIAMOND_db.dmnd",
              "*/gget_diamond_results.json",
              "*/gget_diamond_results.csv"
            ]
          }
        },
        {
          "id": "result_db_prefix",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Database output prefix",
          "doc": "Keep the database created from the reference proteins. The native binary normally appends .dmnd. This is a new database name, not an existing index input. CWL collects databases saved directly in the working directory.",
          "outputBinding": {
            "glob": "*.dmnd"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -bin/--diamond_binary."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "translated"
              },
              {
                "input": "db_prefix"
              },
              {
                "input": "diamond_dir"
              },
              {
                "input": "csv"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-query_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query_file"
              }
            },
            "doc": "A file is required in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-reference_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference_file"
              }
            },
            "doc": "This form requires a reference.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Compare proteins against the reference set",
            "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "quiet"
              },
              {
                "input": "translated"
              },
              {
                "input": "db_prefix"
              },
              {
                "input": "diamond_dir"
              },
              {
                "input": "csv"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "diamond-csv",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "diamond-keep-db",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Read retained.dmnd.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "db_prefix"
                    },
                    "value": "retained"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                        "input": "query_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference_file"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "translated"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "diamond_dir"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-csv/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-keep-db/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-diamond_dir",
              "named-db_prefix"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-csv/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-keep-db/result.json"
            ]
          },
          {
            "key": "translate",
            "label": "Compare a translated query against protein references",
            "doc": "Provide a nucleotide FASTA and a protein reference FASTA. Query coordinates refer to the nucleotide sequence.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "translated"
              },
              {
                "input": "quiet"
              },
              {
                "input": "db_prefix"
              },
              {
                "input": "diamond_dir"
              },
              {
                "input": "csv"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "translated"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a nucleotide FASTA and a protein reference FASTA. Query coordinates refer to the nucleotide sequence. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "translated.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "translated"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-translate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "query_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference_file"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "translated"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-translated/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-diamond_dir",
              "named-db_prefix"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-translated/result.json"
            ]
          },
          {
            "key": "save",
            "label": "Keep the formatted table, alignments and database",
            "doc": "Inspect DIAMOND_results.tsv and gget_diamond_results.json or .csv inside the selected directory. This mode also retains DIAMOND_db.dmnd in the tested release.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "diamond_dir"
              },
              {
                "input": "threads"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "quiet"
              },
              {
                "input": "translated"
              },
              {
                "input": "db_prefix"
              },
              {
                "input": "csv"
              }
            ],
            "common": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "diamond_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect DIAMOND_results.tsv and gget_diamond_results.json or .csv inside the selected directory. This mode also retains DIAMOND_db.dmnd in the tested release. Read alignments/DIAMOND_db.dmnd, alignments/DIAMOND_results.tsv, alignments/gget_diamond_results.json.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "diamond_dir"
                    },
                    "value": "alignments"
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "sensitivity"
                    },
                    "value": "sensitive"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "diamond-dir-csv",
                "doc": "Inspect DIAMOND_results.tsv and gget_diamond_results.json or .csv inside the selected directory. This mode also retains DIAMOND_db.dmnd in the tested release. Read csv results/DIAMOND_db.dmnd, csv results/DIAMOND_results.tsv, csv results/gget_diamond_results.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "diamond_dir"
                    },
                    "value": "csv results"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "query_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference_file"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "diamond_dir"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-dir/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-dir-csv/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-diamond_dir",
              "named-db_prefix"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-dir/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-dir-csv/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-diamond_dir",
            "label": "Alignment result directory",
            "doc": "Keep the raw tabular hits, formatted report and default reference database together. Gget creates this directory. Its JSON or CSV report is machine-readable without the stdout version line. CWL returns the individual tables and database from one immediate results directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "diamond_dir"
              }
            },
            "output": "result_diamond_dir"
          },
          {
            "key": "named-db_prefix",
            "label": "Database output prefix",
            "doc": "Keep the database created from the reference proteins. The native binary normally appends .dmnd. This is a new database name, not an existing index input. CWL collects databases saved directly in the working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "db_prefix"
              }
            },
            "output": "result_db_prefix"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#match-literals",
      "class": "CommandLineTool",
      "label": "Search query sequences against reference sequences",
      "doc": "Use gget diamond to compare query records to a local reference protein set. A reference FASTA keeps its IDs. Inline references are labeled by position.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "diamond"
      ],
      "inputs": [
        {
          "id": "query_text",
          "label": "Query sequences",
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
          "doc": "Purpose: Align the supplied sequences to the reference protein set.\nValue: One literal sequence per item.\nIf omitted: This input form requires query sequence text.\nConditions: Use a homogeneous alphabet. Sequence strings and reference records have separate positions.\nExample: Supply the literal protein sequence in the direct-input example."
        },
        {
          "id": "reference_text",
          "label": "Reference protein sequences",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-ref",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Use the supplied reference proteins as the subjects of the alignment.\nValue: One protein sequence per item after the reference option.\nIf omitted: This form requires a nonempty reference list.\nConditions: Gget assigns synthetic record identifiers to literals. A named FASTA preserves provided identifiers.\nExample: Provide the two reference proteins in the literal example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ref",
            "long": "--reference"
          }
        },
        {
          "id": "sensitivity",
          "label": "DIAMOND sensitivity",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fast",
                "mid-sensitive",
                "sensitive",
                "more-sensitive",
                "very-sensitive",
                "ultra-sensitive"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-s"
          },
          "doc": "Purpose: Select the native sensitivity preset.\nValue: fast prioritizes speed. Other presets increase search sensitivity through ultra-sensitive.\nIf omitted: The package selects very-sensitive.\nConditions: This option changes the search, not the result format. Keep the same preset when comparing runs.\nExample: Choose sensitive for the named output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--sensitivity"
          }
        },
        {
          "id": "threads",
          "label": "Alignment threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker-thread count for the bundled DIAMOND search.\nValue: An integer thread count.\nIf omitted: The upstream default is one.\nConditions: Any effective limit also depends on the resources assigned to the container.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This input form models protein hits on stdout. File/database output and translated queries are illustrated by the paired-FASTA form.",
          "Native options outside this form: -x/--translated, -db/--diamond_db, -bin/--diamond_binary, -csv/--csv, -o/--out."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "query_text"
              },
              {
                "input": "reference_text"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-query_text",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "query_text"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "query_text"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This input form requires query sequence text.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-reference_text",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_text"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "reference_text"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This form requires a nonempty reference list.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Compare proteins against the reference set",
            "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_text"
              },
              {
                "input": "reference_text"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              },
              {
                "input": "sensitivity"
              }
            ],
            "common": [
              {
                "input": "query_text"
              },
              {
                "input": "reference_text"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_text"
                    },
                    "value": [
                      "MSTYNIQANAFRFRIHDWWARFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reference_text"
                    },
                    "value": [
                      "MSTYNIQANAFRFRIHDWWARFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ",
                      "MSTYNIQANAFRFRIHDWWAFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "query_text"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "query_text"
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
                            "input": "reference_text"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "reference_text"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-literal/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-literal/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#match-literals-to-file",
      "class": "CommandLineTool",
      "label": "Search query sequences against a reference FASTA",
      "doc": "Use gget diamond to compare query records to a local reference protein set. A reference FASTA keeps its IDs. Inline references are labeled by position.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "diamond"
      ],
      "inputs": [
        {
          "id": "query_text",
          "label": "Query sequences",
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
          "doc": "Purpose: Align the supplied sequences to the reference protein set.\nValue: One literal sequence per item.\nIf omitted: This input form requires query sequence text.\nConditions: Use a homogeneous alphabet. Sequence strings and reference records have separate positions.\nExample: Supply the literal protein sequence in the direct-input example."
        },
        {
          "id": "reference_file",
          "label": "Protein reference FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-ref",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Index a local set of proteins and search it using the supplied query.\nValue: One named protein FASTA.\nIf omitted: This form requires a reference.\nConditions: The reference is read during the run even when a database output prefix is supplied.\nExample: ref proteins.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-ref",
            "long": "--reference"
          }
        },
        {
          "id": "sensitivity",
          "label": "DIAMOND sensitivity",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fast",
                "mid-sensitive",
                "sensitive",
                "more-sensitive",
                "very-sensitive",
                "ultra-sensitive"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-s"
          },
          "doc": "Purpose: Select the native sensitivity preset.\nValue: fast prioritizes speed. Other presets increase search sensitivity through ultra-sensitive.\nIf omitted: The package selects very-sensitive.\nConditions: This option changes the search, not the result format. Keep the same preset when comparing runs.\nExample: Choose sensitive for the named output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--sensitivity"
          }
        },
        {
          "id": "threads",
          "label": "Alignment threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker-thread count for the bundled DIAMOND search.\nValue: An integer thread count.\nIf omitted: The upstream default is one.\nConditions: Any effective limit also depends on the resources assigned to the container.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This input form models protein hits on stdout. File/database output and translated queries are illustrated by the paired-FASTA form.",
          "Native options outside this form: -x/--translated, -db/--diamond_db, -bin/--diamond_binary, -csv/--csv, -o/--out."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "query_text"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-query_text",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "query_text"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "query_text"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This input form requires query sequence text.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-reference_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "reference_file"
              }
            },
            "doc": "This form requires a reference.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Compare proteins against the reference set",
            "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_text"
              },
              {
                "input": "reference_file"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "quiet"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "query_text"
              },
              {
                "input": "reference_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_text"
                    },
                    "value": [
                      "MSTYNIQANAFRFRIHDWWARFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ"
                    ]
                  },
                  {
                    "ref": {
                      "input": "reference_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "ref proteins.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "sensitivity"
                    },
                    "value": "fast"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "query_text"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "query_text"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference_file"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-mixed/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/native-01/diamond-mixed/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#match-file-to-literals",
      "class": "CommandLineTool",
      "label": "Search a query FASTA against reference sequences",
      "doc": "Use gget diamond to compare query records to a local reference protein set. A reference FASTA keeps its IDs. Inline references are labeled by position.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "diamond"
      ],
      "inputs": [
        {
          "id": "query_file",
          "label": "Query FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read query records for comparison to the reference protein set.\nValue: One FASTA containing the query protein or nucleotide records.\nIf omitted: A file is required in this form.\nConditions: Use a filename containing a dot. Use the translated setting for nucleotide queries against proteins.\nExample: query.fa"
        },
        {
          "id": "reference_text",
          "label": "Reference protein sequences",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-ref",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Use the supplied reference proteins as the subjects of the alignment.\nValue: One protein sequence per item after the reference option.\nIf omitted: This form requires a nonempty reference list.\nConditions: Gget assigns synthetic record identifiers to literals. A named FASTA preserves provided identifiers.\nExample: Provide the two reference proteins in the literal example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ref",
            "long": "--reference"
          }
        },
        {
          "id": "sensitivity",
          "label": "DIAMOND sensitivity",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "fast",
                "mid-sensitive",
                "sensitive",
                "more-sensitive",
                "very-sensitive",
                "ultra-sensitive"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-s"
          },
          "doc": "Purpose: Select the native sensitivity preset.\nValue: fast prioritizes speed. Other presets increase search sensitivity through ultra-sensitive.\nIf omitted: The package selects very-sensitive.\nConditions: This option changes the search, not the result format. Keep the same preset when comparing runs.\nExample: Choose sensitive for the named output directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--sensitivity"
          }
        },
        {
          "id": "threads",
          "label": "Alignment threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-t"
          },
          "doc": "Purpose: Set the worker-thread count for the bundled DIAMOND search.\nValue: An integer thread count.\nIf omitted: The upstream default is one.\nConditions: Any effective limit also depends on the resources assigned to the container.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "This input form models protein hits on stdout. File/database output and translated queries are illustrated by the paired-FASTA form.",
          "Native options outside this form: -x/--translated, -db/--diamond_db, -bin/--diamond_binary, -csv/--csv, -o/--out."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "query_file"
              },
              {
                "input": "reference_text"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-query_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "query_file"
              }
            },
            "doc": "A file is required in this form.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-reference_text",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_text"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "reference_text"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "This form requires a nonempty reference list.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "compare",
            "label": "Compare proteins against the reference set",
            "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_text"
              },
              {
                "input": "quiet"
              },
              {
                "input": "sensitivity"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "query_file"
              },
              {
                "input": "reference_text"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read pairwise hits, including identity, alignment coordinates and score. Terminal output begins with the bundled DIAMOND version even in quiet mode. Choose an output directory for a directly parseable table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "query_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "query.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "reference_text"
                    },
                    "value": [
                      "MSTYNIQANAFRFRIHDWWARFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ",
                      "MSTYNIQANAFRFRIHDWWAFMPEPHLEKPPWATYGRSDFHRYHKQHTNNKLDHRSISQEWNEQ"
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                        "input": "query_file"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "reference_text"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "reference_text"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/diamond-file-literals/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/diamond-file-literals/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stdout starts with the bundled DIAMOND version. When no output directory is chosen the JSON or CSV hit table follows it. A named directory receives a clean formatted table, raw TSV and a database.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing reference is rejected before alignment. Check the directory or the version-prefixed stream for nonempty, parseable hit data.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_diamond.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/diamond/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#list-reference-species",
      "class": "CommandLineTool",
      "label": "List species in an Ensembl release",
      "doc": "List the intersection of species with annotation and sequence directories for the selected collection. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "ref"
      ],
      "inputs": [
        {
          "id": "vertebrates",
          "label": "List vertebrate species",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-l"
          },
          "doc": "Purpose: List the intersection of vertebrate species with genome and annotation directories at this release.\nValue: A switch taking no value.\nIf omitted: The command expects a species name or a different list switch.\nConditions: Use the listing on its own to obtain species names.\nExample: Enable for the release 110 list.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--list_species"
          }
        },
        {
          "id": "nonvertebrates",
          "label": "List non-vertebrate species",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-liv"
          },
          "doc": "Purpose: List species with annotations and genomes from the non-vertebrate service.\nValue: A switch taking no value.\nIf omitted: The command expects a species name or a different list switch.\nConditions: Use the release numbers of the non-vertebrate service.\nExample: Enable to save one species per line.",
          "taffish:cli": {
            "origin": "local",
            "short": "-liv",
            "long": "--list_iv_species"
          }
        },
        {
          "id": "release",
          "label": "Ensembl release",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Select the release used to look up the reference or core database.\nValue: An integer Ensembl release number, in the numbering system used by that service.\nIf omitted: The program queries the available release for the selected service.\nConditions: In search, a fully specified core database takes precedence. Vertebrate and non-vertebrate services number releases separately.\nExample: 110",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--release"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -w/--which, -ftp/--ftp, -d/--download, -od/--out_dir, -q/--quiet, -s/--species."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "vertebrates"
              },
              {
                "input": "nonvertebrates"
              },
              {
                "input": "release"
              },
              {
                "input": "out"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "vertebrates",
            "label": "List vertebrate species",
            "doc": "Select the vertebrate collection. One species is printed per line.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "vertebrates"
              },
              {
                "input": "release"
              },
              {
                "input": "nonvertebrates"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "vertebrates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the vertebrate collection. One species is printed per line. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "vertebrates"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-vertebrates",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "vertebrates"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "nonvertebrates"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-list/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-list/result.json"
            ]
          },
          {
            "key": "other",
            "label": "List species in Ensembl Genomes",
            "doc": "Select the invertebrate and other Ensembl Genomes divisions. Their release numbers are separate.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "nonvertebrates"
              },
              {
                "input": "release"
              },
              {
                "input": "out"
              },
              {
                "input": "vertebrates"
              }
            ],
            "common": [
              {
                "input": "nonvertebrates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the invertebrate and other Ensembl Genomes divisions. Their release numbers are separate. Read species.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nonvertebrates"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 56
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "species.txt"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-other",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nonvertebrates"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "vertebrates"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-list-file/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-list-file/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#reference-links",
      "class": "CommandLineTool",
      "label": "Find reference annotation and sequence files",
      "doc": "Look up Ensembl release metadata for a species. A live run reads the Ensembl release directories. The tested cases return metadata or URLs without downloading the reference files. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "ref"
      ],
      "inputs": [
        {
          "id": "species",
          "label": "Reference species",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the organism whose Ensembl reference resources you want to locate.\nValue: An Ensembl species name, or the supported human, mouse or human_grch37 shortcut.\nIf omitted: A species lookup needs a name. The list forms use no species.\nConditions: The service must offer the selected data in the chosen release. human_grch37 follows the assembly-specific lookup.\nExample: human"
        },
        {
          "id": "which",
          "label": "Reference file classes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select which reference resources are returned.\nValue: A single comma-separated word drawn from gtf, cdna, dna, cds, ncrna and pep, or all.\nIf omitted: Return metadata for all available classes.\nConditions: Use ncrna for noncoding transcripts. The cdrna spelling in the embedded module help is rejected.\nExample: gtf,cdna",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--which"
          }
        },
        {
          "id": "release",
          "label": "Ensembl release",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Select the release used to look up the reference or core database.\nValue: An integer Ensembl release number, in the numbering system used by that service.\nIf omitted: The program queries the available release for the selected service.\nConditions: In search, a fully specified core database takes precedence. Vertebrate and non-vertebrate services number releases separately.\nExample: 110",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--release"
          }
        },
        {
          "id": "ftp",
          "label": "Only resource URLs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-ftp"
          },
          "doc": "Purpose: Return one download URL per selected reference class.\nValue: A switch taking no value.\nIf omitted: Return JSON metadata with links, dates, release and size information.\nConditions: This display switch itself does not download the referenced files. Empty links are possible for absent resources.\nExample: Enable to save one link per line.",
          "taffish:cli": {
            "origin": "local",
            "short": "-ftp",
            "long": "--ftp"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Downloading the reference payloads or selecting a download directory is outside these lookup tasks.",
          "Native options outside this form: -l/--list_species, -liv/--list_iv_species, -d/--download, -od/--out_dir, -s/--species."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "species"
              },
              {
                "input": "which"
              },
              {
                "input": "release"
              },
              {
                "input": "ftp"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-species",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "species"
              }
            },
            "doc": "A species lookup needs a name. The list forms use no species.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "metadata",
            "label": "Look up release, file size and URLs",
            "doc": "Select a species and optionally one or more reference kinds. Use ncrna for noncoding RNA.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "species"
              },
              {
                "input": "which"
              },
              {
                "input": "release"
              },
              {
                "input": "quiet"
              },
              {
                "input": "ftp"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "species"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select a species and optionally one or more reference kinds. Use ncrna for noncoding RNA. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "which"
                    },
                    "value": "gtf"
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "ref-ncrna",
                "doc": "Select a species and optionally one or more reference kinds. Use ncrna for noncoding RNA. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "which"
                    },
                    "value": "ncrna"
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                      "op": "defined",
                      "ref": {
                        "input": "species"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "ftp"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-json/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-ncrna/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-json/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-ncrna/result.json"
            ]
          },
          {
            "key": "links",
            "label": "Write just the reference URLs",
            "doc": "Select FTP-only output to pass the returned locations to a separate retrieval step.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "species"
              },
              {
                "input": "which"
              },
              {
                "input": "release"
              },
              {
                "input": "ftp"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "species"
              },
              {
                "input": "ftp"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select FTP-only output to pass the returned locations to a separate retrieval step. Read reference links.txt.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "species"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "which"
                    },
                    "value": "gtf,cdna"
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  },
                  {
                    "ref": {
                      "input": "ftp"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "reference links.txt"
                  },
                  {
                    "ref": {
                      "input": "quiet"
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
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "species"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ftp"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-urls/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/ref-urls/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Species lists and URL lists contain one item per line. Other reference queries return JSON metadata. A named output receives the requested representation.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_ref.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/ref/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#find-ensembl",
      "class": "CommandLineTool",
      "label": "Find genes or transcripts by keyword",
      "doc": "Provide search terms and an Ensembl species or full core database name. Results include stable IDs and names. The query normally needs the Ensembl SQL service. Offline tests use a small local database. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "search"
      ],
      "inputs": [
        {
          "id": "words",
          "label": "Search terms",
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
          "doc": "Purpose: Find gene or transcript identifiers by matching terms to names, descriptions, synonyms or attributes.\nValue: Supply one or more terms as individual arguments. Gget also splits items at commas.\nIf omitted: At least one term is required.\nConditions: Use the all-terms switch setting when every term must match. Matches depend on the selected database and release.\nExample: Enter actin and housekeeping as two items."
        },
        {
          "id": "database_species",
          "label": "Species or Ensembl core database",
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
          "doc": "Purpose: Select the database searched for the supplied words.\nValue: An Ensembl species, human or mouse, or a full core database name.\nIf omitted: The search requires this argument.\nConditions: A fully specified core database overrides the release selection. The service and its public SQL endpoint are required for live data.\nExample: homo_sapiens_core_110_38",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--species"
          }
        },
        {
          "id": "release",
          "label": "Ensembl release",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Select the release used to look up the reference or core database.\nValue: An integer Ensembl release number, in the numbering system used by that service.\nIf omitted: The program queries the available release for the selected service.\nConditions: In search, a fully specified core database takes precedence. Vertebrate and non-vertebrate services number releases separately.\nExample: 110",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--release"
          }
        },
        {
          "id": "id_type",
          "label": "Identifier level",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "gene",
                "transcript"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-t"
          },
          "doc": "Purpose: Select identifiers for genes or transcripts.\nValue: Select gene for gene-level records or transcript for transcript-level records.\nIf omitted: Search genes.\nConditions: The same terms can match different records at each level.\nExample: transcript",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--id_type"
          }
        },
        {
          "id": "join_terms",
          "label": "Combine search terms",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "and",
                "or"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-ao"
          },
          "doc": "Purpose: Control how result sets from multiple search terms are combined.\nValue: Select and for the intersection of the results, or select or for their union.\nIf omitted: Use or.\nConditions: This distinction matters when more than one search term is supplied.\nExample: and",
          "taffish:cli": {
            "origin": "local",
            "short": "-ao",
            "long": "--andor"
          }
        },
        {
          "id": "search_limit",
          "label": "Maximum rows",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-l"
          },
          "doc": "Purpose: Limit the sorted result rows returned by this query.\nValue: An integer row count.\nIf omitted: Return all matching results.\nConditions: The release applies the limit to aggregated matches after searching. Zero requests zero rows.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--limit"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default is a JSON list of Ensembl matches. CSV uses a header row. An empty selection can return an empty list.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The default is a JSON list of Ensembl matches. CSV uses a header row. An empty selection can return an empty list."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated keyword, sequence-type and JSON spellings are outside the form.",
          "Native options outside this form: -sw/--searchwords, --seqtype, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "release"
              },
              {
                "input": "id_type"
              },
              {
                "input": "join_terms"
              },
              {
                "input": "search_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-words",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "words"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "words"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one term is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-database_species",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "database_species"
              }
            },
            "doc": "The search requires this argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "any",
            "label": "Find gene records matching any term",
            "doc": "Search gene records. OR is the default and an empty result is a valid result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "release"
              },
              {
                "input": "quiet"
              },
              {
                "input": "id_type"
              },
              {
                "input": "join_terms"
              },
              {
                "input": "search_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Search gene records. OR is the default and an empty result is a valid result. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "words"
                    },
                    "value": [
                      "actin",
                      "housekeeping"
                    ]
                  },
                  {
                    "ref": {
                      "input": "database_species"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "search-empty",
                "doc": "Search gene records. OR is the default and an empty result is a valid result. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "words"
                    },
                    "value": [
                      "nomatchingkeyword"
                    ]
                  },
                  {
                    "ref": {
                      "input": "database_species"
                    },
                    "value": "homo_sapiens_core_110_38"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-any",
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
                            "input": "words"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "words"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "database_species"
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
                              "input": "id_type"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "id_type"
                          },
                          "value": "gene"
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
                              "input": "join_terms"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "join_terms"
                          },
                          "value": "or"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-any/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-empty/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-any/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-empty/result.json"
            ]
          },
          {
            "key": "all",
            "label": "Require every search term",
            "doc": "Choose AND when each returned record must match all supplied words.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "join_terms"
              },
              {
                "input": "search_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              },
              {
                "input": "release"
              },
              {
                "input": "id_type"
              }
            ],
            "common": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "join_terms"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose AND when each returned record must match all supplied words. Read found genes.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "words"
                    },
                    "value": [
                      "actin,housekeeping"
                    ]
                  },
                  {
                    "ref": {
                      "input": "database_species"
                    },
                    "value": "homo_sapiens_core_110_38"
                  },
                  {
                    "ref": {
                      "input": "join_terms"
                    },
                    "value": "and"
                  },
                  {
                    "ref": {
                      "input": "search_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "found genes.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-all",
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
                            "input": "words"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "words"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "database_species"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "join_terms"
                      },
                      "value": "and"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-all/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-all/result.json"
            ]
          },
          {
            "key": "transcripts",
            "label": "Search transcript descriptions",
            "doc": "Select transcript IDs to query transcript records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "release"
              },
              {
                "input": "id_type"
              },
              {
                "input": "quiet"
              },
              {
                "input": "join_terms"
              },
              {
                "input": "search_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "words"
              },
              {
                "input": "database_species"
              },
              {
                "input": "id_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select transcript IDs to query transcript records. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "words"
                    },
                    "value": [
                      "actin"
                    ]
                  },
                  {
                    "ref": {
                      "input": "database_species"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "release"
                    },
                    "value": 110
                  },
                  {
                    "ref": {
                      "input": "id_type"
                    },
                    "value": "transcript"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcripts",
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
                            "input": "words"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "words"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "database_species"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "id_type"
                      },
                      "value": "transcript"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-transcript/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/search-transcript/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default is a JSON list of Ensembl matches. CSV uses a header row. An empty selection can return an empty list.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_search.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/search/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#gene-records",
      "class": "CommandLineTool",
      "label": "Read Ensembl gene and transcript annotations",
      "doc": "Look up stable IDs. For an Ensembl-only result explicitly disable both additional lookups. A default CLI call also queries NCBI and UniProt. Select the additional structure-ID lookup when needed. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "info"
      ],
      "inputs": [
        {
          "id": "ids",
          "label": "Ensembl identifiers",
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
          "doc": "Purpose: Select the genes or transcripts to look up.\nValue: One identifier per item, or a comma-separated item. Identifiers can carry version suffixes.\nIf omitted: At least one identifier is required.\nConditions: For Ensembl identifiers the release removes the version suffix before the service lookup. Returned metadata can carry a newer version.\nExample: ENSG00000075624 and ENSG00000111640"
        },
        {
          "id": "no_ncbi",
          "label": "Skip NCBI annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Disable the extra NCBI lookup during an identifier query.\nValue: A switch taking no value.\nIf omitted: The query can retrieve NCBI metadata.\nConditions: This switch turns that source off. Use it with the UniProt exclusion for an Ensembl-only task.\nExample: Enable to limit external metadata sources.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n",
            "long": "--ncbi"
          }
        },
        {
          "id": "no_uniprot",
          "label": "Skip UniProt annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-u"
          },
          "doc": "Purpose: Disable the extra UniProt metadata lookup for each identifier.\nValue: A switch taking no value.\nIf omitted: The module can retrieve UniProt metadata.\nConditions: Use with the NCBI exclusion for the Ensembl-only example.\nExample: Enable to retrieve only Ensembl metadata with the other exclusion.",
          "taffish:cli": {
            "origin": "local",
            "short": "-u",
            "long": "--uniprot"
          }
        },
        {
          "id": "pdb_ids",
          "label": "Associated PDB identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-pdb"
          },
          "doc": "Purpose: Ask for the structural cross-references of the looked-up entry.\nValue: A switch taking no value.\nIf omitted: Skip this additional source.\nConditions: Results depend on available cross-references and resource availability.\nExample: Enable when structural cross-references are needed.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pdb",
            "long": "--pdb"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The JSON object is keyed by stable identifier. CSV writes a table. No recognized IDs can leave stdout empty.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The JSON object is keyed by stable identifier. CSV writes a table. No recognized IDs can leave stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated spellings are outside the current forms. The examples use constructed responses from the named providers.",
          "Native options outside this form: -eo/--ensembl_only, -id/--ens_ids, -j/--json, -e/--expand."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "ids"
              },
              {
                "input": "no_ncbi"
              },
              {
                "input": "no_uniprot"
              },
              {
                "input": "pdb_ids"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-ids",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ids"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "ids"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one identifier is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "linked",
            "label": "Combine Ensembl, NCBI and UniProt annotations",
            "doc": "Read the merged record and its provider-specific identifiers and descriptions.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_ncbi"
              },
              {
                "input": "no_uniprot"
              },
              {
                "input": "pdb_ids"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the merged record and its provider-specific identifiers and descriptions. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-linked",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "no_ncbi"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "no_uniprot"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "pdb_ids"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/info-linked/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/info-linked/result.json"
            ]
          },
          {
            "key": "structures",
            "label": "Include linked PDB identifiers",
            "doc": "Enable the structure lookup to consult PDBe in addition to the default providers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "pdb_ids"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_ncbi"
              },
              {
                "input": "no_uniprot"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "pdb_ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enable the structure lookup to consult PDBe in addition to the default providers. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "pdb_ids"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-structures",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_ids"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/info-pdb-links/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/info-pdb-links/result.json"
            ]
          },
          {
            "key": "ensembl",
            "label": "Read Ensembl annotations without secondary lookups",
            "doc": "Repeat IDs are consolidated. A supplied ID version can resolve to the current version. A missing ID can leave stdout empty.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "no_ncbi"
              },
              {
                "input": "no_uniprot"
              },
              {
                "input": "quiet"
              },
              {
                "input": "pdb_ids"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "no_ncbi"
              },
              {
                "input": "no_uniprot"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Repeat IDs are consolidated. A supplied ID version can resolve to the current version. A missing ID can leave stdout empty. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624.1",
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_ncbi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_uniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "info-csv",
                "doc": "Repeat IDs are consolidated. A supplied ID version can resolve to the current version. A missing ID can leave stdout empty. Read genes.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000111640",
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_ncbi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_uniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "genes.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "info-empty",
                "doc": "Repeat IDs are consolidated. A supplied ID version can resolve to the current version. A missing ID can leave stdout empty. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000000000"
                    ]
                  },
                  {
                    "ref": {
                      "input": "no_ncbi"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_uniprot"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-ensembl",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_ncbi"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "no_uniprot"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "pdb_ids"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-json/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-csv/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-empty/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-json/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-csv/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/info-empty/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The JSON object is keyed by stable identifier. CSV writes a table. No recognized IDs can leave stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_info.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/info/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#gene-sequences",
      "class": "CommandLineTool",
      "label": "Retrieve FASTA for a gene or transcript",
      "doc": "Select stable gene or transcript IDs. Ensembl supplies nucleotide sequences. For translated sequences the release looks up transcript accessions in UniProt. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "seq"
      ],
      "inputs": [
        {
          "id": "ids",
          "label": "Ensembl identifiers",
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
          "doc": "Purpose: Select the genes or transcripts to look up.\nValue: One identifier per item, or a comma-separated item. Identifiers can carry version suffixes.\nIf omitted: At least one identifier is required.\nConditions: For Ensembl identifiers the release removes the version suffix before the service lookup. Returned metadata can carry a newer version.\nExample: ENSG00000075624 and ENSG00000111640"
        },
        {
          "id": "translate",
          "label": "Protein FASTA",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-t"
          },
          "doc": "Purpose: Ask for the protein sequence associated with the selected gene or transcript.\nValue: A switch taking no value.\nIf omitted: Return nucleotide sequences from Ensembl.\nConditions: Protein lookup resolves the appropriate transcript and relies on UniProt. Unresolved identifiers can yield no sequence.\nExample: Enable to request protein sequences.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--translate"
          }
        },
        {
          "id": "isoforms",
          "label": "Include transcript isoforms",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-iso"
          },
          "doc": "Purpose: Retrieve known transcript sequences for a gene instead of just its directly selected record.\nValue: A switch taking no value.\nIf omitted: Use the directly selected record or canonical translation.\nConditions: The number of returned FASTA records can differ from the number of identifiers supplied.\nExample: Enable for a gene that has multiple transcripts.",
          "taffish:cli": {
            "origin": "local",
            "short": "-iso",
            "long": "--isoforms"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read FASTA on stdout or in the chosen output file. Headers distinguish nucleotide records, transcript IDs and UniProt records.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read FASTA on stdout or in the chosen output file. Headers distinguish nucleotide records, transcript IDs and UniProt records."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Deprecated spellings are available in native help.",
          "Native options outside this form: -id/--ens_ids, --seqtype, --transcribe."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "ids"
              },
              {
                "input": "translate"
              },
              {
                "input": "isoforms"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-ids",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "ids"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "ids"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one identifier is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "nucleotide",
            "label": "Retrieve the nucleotide record for each ID",
            "doc": "Read or save FASTA. The service resolves versioned Ensembl IDs by stable ID.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "quiet"
              },
              {
                "input": "translate"
              },
              {
                "input": "isoforms"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read or save FASTA. The service resolves versioned Ensembl IDs by stable ID. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624",
                      "ENSG00000111640"
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "seq-save",
                "doc": "Read or save FASTA. The service resolves versioned Ensembl IDs by stable ID. Read genes.fa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624.1"
                    ]
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "genes.fa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-nucleotide",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "isoforms"
                        },
                        "value": true
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "translate"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/seq-print/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/seq-save/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/seq-print/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/seq-save/result.json"
            ]
          },
          {
            "key": "transcripts",
            "label": "Retrieve transcript FASTA for a gene",
            "doc": "Ask Ensembl for the gene's transcript IDs and retrieve their nucleotide sequences.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "isoforms"
              },
              {
                "input": "quiet"
              },
              {
                "input": "translate"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "isoforms"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Ask Ensembl for the gene's transcript IDs and retrieve their nucleotide sequences. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "isoforms"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-transcripts",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "isoforms"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "translate"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-isoforms/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-isoforms/result.json"
            ]
          },
          {
            "key": "protein",
            "label": "Retrieve the canonical protein FASTA",
            "doc": "Look up the canonical transcript and request its amino acid sequence from UniProt.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "translate"
              },
              {
                "input": "quiet"
              },
              {
                "input": "isoforms"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "translate"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Look up the canonical transcript and request its amino acid sequence from UniProt. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-protein",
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
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "translate"
                      },
                      "value": true
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "eq",
                        "ref": {
                          "input": "isoforms"
                        },
                        "value": true
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-polypeptide/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-polypeptide/result.json"
            ]
          },
          {
            "key": "proteins",
            "label": "Retrieve the available protein isoforms",
            "doc": "Select both switches and use a gene ID to query the transcript list and its translated records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "translate"
              },
              {
                "input": "isoforms"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "translate"
              },
              {
                "input": "isoforms"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select both switches and use a gene ID to query the transcript list and its translated records. Read products.fa.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "translate"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "isoforms"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "products.fa"
                  },
                  {
                    "ref": {
                      "input": "quiet"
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "translate"
                      },
                      "value": true
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "isoforms"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-protein-isoforms/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/seq-protein-isoforms/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read FASTA on stdout or in the chosen output file. Headers distinguish nucleotide records, transcript IDs and UniProt records.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_seq.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/seq/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#expression-atlas",
      "class": "CommandLineTool",
      "label": "Explore ARCHS4 gene expression",
      "doc": "Choose correlated genes or a tissue expression distribution for one gene symbol. The two services return different columns. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "archs4"
      ],
      "inputs": [
        {
          "id": "symbol",
          "label": "Gene symbol",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the gene whose expression neighbors or tissue summary are requested.\nValue: One gene symbol. ARCHS4 uppercases the symbol for lookup.\nIf omitted: The query requires a gene.\nConditions: Use a human or mouse symbol appropriate for the requested data.\nExample: ACTB"
        },
        {
          "id": "archs_kind",
          "label": "ARCHS4 result",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "correlation",
                "tissue"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-w"
          },
          "doc": "Purpose: Select the coexpression ranking or tissue expression table.\nValue: correlation ranks other genes. The tissue option returns expression summaries by tissue.\nIf omitted: Use correlation.\nConditions: The count applies to the correlation query and species selection applies to tissue.\nExample: tissue",
          "taffish:cli": {
            "origin": "local",
            "short": "-w",
            "long": "--which"
          }
        },
        {
          "id": "gene_count",
          "label": "Number of correlated genes",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-gc"
          },
          "doc": "Purpose: Set the requested number of gene neighbors.\nValue: Number of returned neighbors after exclusion of the queried gene.\nIf omitted: ARCHS4 requests 100 neighboring genes.\nConditions: Gget requests one additional row so it can drop self-correlation.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "short": "-gc",
            "long": "--gene_count"
          }
        },
        {
          "id": "archs_species",
          "label": "Tissue atlas species",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "human",
                "mouse"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-s"
          },
          "doc": "Purpose: Select the organism used for the expression atlas.\nValue: human and mouse refer to the corresponding ARCHS4 atlas.\nIf omitted: Use human.\nConditions: This setting affects tissue queries. The correlation request has no species parameter.\nExample: mouse",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--species"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A successful lookup returns correlation or tissue expression rows in JSON or CSV. A missing symbol can produce empty stdout.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "A successful lookup returns correlation or tissue expression rows in JSON or CSV. A missing symbol can produce empty stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Direct Ensembl-ID resolution and deprecated options are outside the symbol examples.",
          "Native options outside this form: -e/--ensembl, -g/--gene, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "symbol"
              },
              {
                "input": "archs_kind"
              },
              {
                "input": "gene_count"
              },
              {
                "input": "archs_species"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-symbol",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "symbol"
              }
            },
            "doc": "The query requires a gene.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "correlation",
            "label": "Find correlated genes",
            "doc": "The release removes the query gene from its Pearson correlation results. A missing symbol may yield no table.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbol"
              },
              {
                "input": "gene_count"
              },
              {
                "input": "quiet"
              },
              {
                "input": "archs_kind"
              },
              {
                "input": "archs_species"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbol"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The release removes the query gene from its Pearson correlation results. A missing symbol may yield no table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbol"
                    },
                    "value": "actb"
                  },
                  {
                    "ref": {
                      "input": "gene_count"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "archs-corr-file",
                "doc": "The release removes the query gene from its Pearson correlation results. A missing symbol may yield no table. Read correlation.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbol"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "gene_count"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "correlation.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "archs-empty",
                "doc": "The release removes the query gene from its Pearson correlation results. A missing symbol may yield no table. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbol"
                    },
                    "value": "MISSINGDEMO"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-correlation",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "symbol"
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
                              "input": "archs_kind"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "archs_kind"
                          },
                          "value": "correlation"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-corr/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-corr-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-empty/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-corr/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-corr-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-empty/result.json"
            ]
          },
          {
            "key": "tissue",
            "label": "Find tissues with high median expression",
            "doc": "Select the atlas species. Rows without a median are removed and ties are ordered by tissue ID.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbol"
              },
              {
                "input": "archs_kind"
              },
              {
                "input": "archs_species"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gene_count"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbol"
              },
              {
                "input": "archs_kind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the atlas species. Rows without a median are removed and ties are ordered by tissue ID. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbol"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "archs_kind"
                    },
                    "value": "tissue"
                  },
                  {
                    "ref": {
                      "input": "archs_species"
                    },
                    "value": "mouse"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tissue",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "symbol"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "archs_kind"
                      },
                      "value": "tissue"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-tissue/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/archs-tissue/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A successful lookup returns correlation or tissue expression rows in JSON or CSV. A missing symbol can produce empty stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_archs4.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/archs4/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#expression-calls",
      "class": "CommandLineTool",
      "label": "Read anatomical expression calls from Bgee",
      "doc": "Select expression explicitly and supply gene IDs from one species. The default ortholog request fails even for one ID in this release. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "bgee"
      ],
      "inputs": [
        {
          "id": "bgee_ids",
          "label": "Bgee gene identifiers",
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
          "doc": "Purpose: Retrieve expression calls for the selected genes.\nValue: One or more Ensembl gene IDs from the same species.\nIf omitted: At least one gene ID is required.\nConditions: Even one ID reaches Bgee as a Python list in this CLI release. The ortholog route rejects it. Select expression for data.\nExample: ENSG00000075624"
        },
        {
          "id": "bgee_kind",
          "label": "Bgee resource",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "expression",
                "orthologs"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-t"
          },
          "doc": "Purpose: Choose the Bgee data resource.\nValue: expression requests anatomical expression calls. The orthologs option requests cross-species matches.\nIf omitted: The native default is orthologs, which rejects the CLI list in this release.\nConditions: The expression task requires explicitly selecting expression, including for a single ID.\nExample: expression",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--type"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Expression requests return anatomical entity IDs and names, expression calls, scores and confidence. CSV can be written directly to a named file.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "The default ortholog route rejects the CLI list of gene identifiers, including a single-element list. The expression route was verified.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Expression requests return anatomical entity IDs and names, expression calls, scores and confidence. CSV can be written directly to a named file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The default ortholog route rejects the CLI list of gene identifiers, including a single-element list. The expression route was verified."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Ortholog data cannot be obtained through the observed CLI argument path."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "bgee_ids"
              },
              {
                "input": "bgee_kind"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-bgee_ids",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "bgee_ids"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "bgee_ids"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene ID is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-bgee_kind",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "bgee_kind"
              }
            },
            "doc": "The native default is orthologs, which rejects the CLI list in this release.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "expression-route",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "bgee_kind"
              },
              "value": "expression"
            },
            "doc": "The native CLI can retrieve expression calls only through an explicit expression request.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "expression",
            "label": "Request expression calls for one or more genes",
            "doc": "Inspect the anatomical entity, expression state, score and confidence in the returned records.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bgee_ids"
              },
              {
                "input": "bgee_kind"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "bgee_ids"
              },
              {
                "input": "bgee_kind"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the anatomical entity, expression state, score and confidence in the returned records. Read expression.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bgee_ids"
                    },
                    "value": [
                      "ENSG00000075624"
                    ]
                  },
                  {
                    "ref": {
                      "input": "bgee_kind"
                    },
                    "value": "expression"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "expression.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "bgee-ids",
                "doc": "Inspect the anatomical entity, expression state, score and confidence in the returned records. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bgee_ids"
                    },
                    "value": [
                      "ENSG00000075624",
                      "ENSG00000111640"
                    ]
                  },
                  {
                    "ref": {
                      "input": "bgee_kind"
                    },
                    "value": "expression"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expression",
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
                            "input": "bgee_ids"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "bgee_ids"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "bgee_kind"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bgee_kind"
                      },
                      "value": "expression"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/bgee-expression/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/bgee-ids/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/bgee-expression/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/bgee-ids/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Expression requests return anatomical entity IDs and names, expression calls, scores and confidence. CSV can be written directly to a named file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The default ortholog route rejects the CLI list of gene identifiers, including a single-element list. The expression route was verified.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_bgee.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/bgee/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#cube-specificity",
      "class": "CommandLineTool",
      "label": "Compare gene specificity scores",
      "doc": "Request 8cube specificity records for one or more gene symbols or Ensembl IDs. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "8cube",
        "specificity"
      ],
      "inputs": [
        {
          "id": "symbols",
          "label": "Gene symbols or identifiers",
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
          "doc": "Purpose: Select the genes to include in this expression or annotation query.\nValue: One symbol or supported gene identifier per item, in the supplied order.\nIf omitted: At least one gene is required.\nConditions: Use the identifier convention of the selected service. Mouse Ensembl version suffixes are retained in 8cube requests.\nExample: ACTB and GAPDH"
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "symbols"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-symbols",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "symbols"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "symbols"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "specificity",
            "label": "Read specificity scores",
            "doc": "The returned table associates gene identifiers with specificity values.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbols"
              },
              {
                "input": "quiet"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbols"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The returned table associates gene identifiers with specificity values. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ACTB",
                      "GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cube-spec-csv",
                "doc": "The returned table associates gene identifiers with specificity values. Read specificity.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ACTB"
                    ]
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "specificity.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-specificity",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "symbols"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "symbols"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/cube-spec/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/cube-spec-csv/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/cube-spec/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/cube-spec-csv/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-specificity/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#cube-block",
      "class": "CommandLineTool",
      "label": "Read specificity for a selected partition",
      "doc": "Gene identifiers, an analysis level and its partition together identify the requested block scores. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "8cube",
        "psi_block"
      ],
      "inputs": [
        {
          "id": "symbols",
          "label": "Gene symbols or identifiers",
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
          "doc": "Purpose: Select the genes to include in this expression or annotation query.\nValue: One symbol or supported gene identifier per item, in the supplied order.\nIf omitted: At least one gene is required.\nConditions: Use the identifier convention of the selected service. Mouse Ensembl version suffixes are retained in 8cube requests.\nExample: ACTB and GAPDH"
        },
        {
          "id": "analysis_level",
          "label": "8cube analysis level",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-al",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the tissue or cross-tissue analysis from which to return the statistic.\nValue: The service's analysis label, including its capitalization.\nIf omitted: Block and expression queries require a level.\nConditions: Use a partition supported for the requested level. This endpoint returns columns for the selected partition.\nExample: Kidney",
          "taffish:cli": {
            "origin": "local",
            "short": "-al",
            "long": "--analysis_level"
          }
        },
        {
          "id": "analysis_type",
          "label": "8cube partition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-at",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how the samples are partitioned within this analysis level.\nValue: A service-defined partition label with its punctuation.\nIf omitted: Block and expression queries require a partition.\nConditions: The fixed release examples pair Kidney with Sex:Celltype and Across_tissues with Sex:Strain.\nExample: Sex:Celltype",
          "taffish:cli": {
            "origin": "local",
            "short": "-at",
            "long": "--analysis_type"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-symbols",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "symbols"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "symbols"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-analysis_level",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "analysis_level"
              }
            },
            "doc": "Block and expression queries require a level.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-analysis_type",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "analysis_type"
              }
            },
            "doc": "Block and expression queries require a partition.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "block",
            "label": "Read block specificity",
            "doc": "Use a compatible analysis-level and partition pair from the service.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              },
              {
                "input": "quiet"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a compatible analysis-level and partition pair from the service. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "GJB4"
                    ]
                  },
                  {
                    "ref": {
                      "input": "analysis_level"
                    },
                    "value": "Across_tissues"
                  },
                  {
                    "ref": {
                      "input": "analysis_type"
                    },
                    "value": "Sex:Strain"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cube-block-csv-file",
                "doc": "Use a compatible analysis-level and partition pair from the service. Read block.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "GJB4"
                    ]
                  },
                  {
                    "ref": {
                      "input": "analysis_level"
                    },
                    "value": "Across_tissues"
                  },
                  {
                    "ref": {
                      "input": "analysis_type"
                    },
                    "value": "Sex:Strain"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "block.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-block",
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
                            "input": "symbols"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "symbols"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "analysis_level"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "analysis_type"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/cube-block-source/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-05/cube-block-csv-file/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/cube-block-source/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-05/cube-block-csv-file/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-psi_block/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#cube-expression",
      "class": "CommandLineTool",
      "label": "Read expression for a selected partition",
      "doc": "Supply one or more gene identifiers and the analysis level and partition labels published by the service. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "8cube",
        "expression"
      ],
      "inputs": [
        {
          "id": "symbols",
          "label": "Gene symbols or identifiers",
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
          "doc": "Purpose: Select the genes to include in this expression or annotation query.\nValue: One symbol or supported gene identifier per item, in the supplied order.\nIf omitted: At least one gene is required.\nConditions: Use the identifier convention of the selected service. Mouse Ensembl version suffixes are retained in 8cube requests.\nExample: ACTB and GAPDH"
        },
        {
          "id": "analysis_level",
          "label": "8cube analysis level",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-al",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the tissue or cross-tissue analysis from which to return the statistic.\nValue: The service's analysis label, including its capitalization.\nIf omitted: Block and expression queries require a level.\nConditions: Use a partition supported for the requested level. This endpoint returns columns for the selected partition.\nExample: Kidney",
          "taffish:cli": {
            "origin": "local",
            "short": "-al",
            "long": "--analysis_level"
          }
        },
        {
          "id": "analysis_type",
          "label": "8cube partition",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-at",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose how the samples are partitioned within this analysis level.\nValue: A service-defined partition label with its punctuation.\nIf omitted: Block and expression queries require a partition.\nConditions: The fixed release examples pair Kidney with Sex:Celltype and Across_tissues with Sex:Strain.\nExample: Sex:Celltype",
          "taffish:cli": {
            "origin": "local",
            "short": "-at",
            "long": "--analysis_type"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-symbols",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "symbols"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "symbols"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-analysis_level",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "analysis_level"
              }
            },
            "doc": "Block and expression queries require a level.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-analysis_type",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "analysis_type"
              }
            },
            "doc": "Block and expression queries require a partition.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "expression",
            "label": "Read expression in a tissue partition",
            "doc": "Separate gene identifiers from the case-sensitive analysis and partition values.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "quiet"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbols"
              },
              {
                "input": "analysis_level"
              },
              {
                "input": "analysis_type"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Separate gene identifiers from the case-sensitive analysis and partition values. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ENSMUSG00000030945.18"
                    ]
                  },
                  {
                    "ref": {
                      "input": "analysis_level"
                    },
                    "value": "Kidney"
                  },
                  {
                    "ref": {
                      "input": "analysis_type"
                    },
                    "value": "Sex:Celltype"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cube-expression-json-file",
                "doc": "Separate gene identifiers from the case-sensitive analysis and partition values. Read expression.json.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ENSMUSG00000030945.18"
                    ]
                  },
                  {
                    "ref": {
                      "input": "analysis_level"
                    },
                    "value": "Kidney"
                  },
                  {
                    "ref": {
                      "input": "analysis_type"
                    },
                    "value": "Sex:Celltype"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "expression.json"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expression",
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
                            "input": "symbols"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "symbols"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "analysis_level"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "analysis_type"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/cube-expression-source/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-05/cube-expression-json-file/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/cube-expression-source/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-05/cube-expression-json-file/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The selected 8cube service returns tabular data. Gget emits JSON records by default, or a CSV table on request.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_8cube.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/8cube-expression/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#structure-record",
      "class": "CommandLineTool",
      "label": "Retrieve human structure coordinates or metadata",
      "doc": "Select a structure accession and resource. Coordinate, whole-entry and assembly requests return different formats. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "pdb"
      ],
      "inputs": [
        {
          "id": "pdb_id",
          "label": "PDB accession",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the public structure record or the metadata associated with it.\nValue: A PDB accession, using the case expected by the requested service.\nIf omitted: The record lookup needs an accession.\nConditions: An entry, assembly, entity and chain have different identifiers.\nExample: 4HHB"
        },
        {
          "id": "pdb_resource",
          "label": "Structure resource",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "pdb",
                "mmcif",
                "entry",
                "pubmed",
                "assembly",
                "branched_entity",
                "nonpolymer_entity",
                "polymer_entity",
                "uniprot",
                "branched_entity_instance",
                "polymer_entity_instance",
                "nonpolymer_entity_instance"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-r"
          },
          "doc": "Purpose: Select a coordinate file, publication record or structural metadata.\nValue: pdb and mmcif return coordinate text. entry and pubmed return general metadata. Assembly, entity, mapping and instance resources select a component.\nIf omitted: Try legacy PDB coordinates first.\nConditions: A legacy PDB request can fall back to mmCIF with a warning. Component resources require the appropriate assembly, entity or chain identifier.\nExample: entry",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--resource"
          }
        },
        {
          "id": "component",
          "label": "Assembly, entity or chain identifier",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the component within this PDB entry.\nValue: An assembly or entity number as text, or a chain identifier for an entity-instance resource.\nIf omitted: Whole-entry and coordinate requests need no component.\nConditions: Assembly, entity, UniProt mapping and instance resources require an identifier.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--identifier"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read text coordinates for PDB or mmCIF, or JSON for structured RCSB resources. Empty stdout may indicate that the resource was unavailable.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read text coordinates for PDB or mmCIF, or JSON for structured RCSB resources. Empty stdout may indicate that the resource was unavailable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Branched and nonpolymer entities and UniProt mapping have no positive data example here. The fixed release treats returned metadata as a JSON object."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-pdb_id",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "pdb_id"
              }
            },
            "doc": "The record lookup needs an accession.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "component-id",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "component"
              }
            },
            "doc": "The selected assembly, entity or chain needs its component identifier.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "assembly"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "branched_entity"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "nonpolymer_entity"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "polymer_entity"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "uniprot"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "branched_entity_instance"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "polymer_entity_instance"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "pdb_resource"
                  },
                  "value": "nonpolymer_entity_instance"
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "pdb",
            "label": "Retrieve PDB coordinates",
            "doc": "Inspect the actual format. A missing legacy PDB file can lead to an mmCIF result even when the output name ends in .pdb.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "out"
              },
              {
                "input": "component"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the actual format. A missing legacy PDB file can lead to an mmCIF result even when the output name ends in .pdb. Read entry.pdb.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "pdb"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "entry.pdb"
                  }
                ]
              },
              {
                "key": "pdb-fallback",
                "doc": "Inspect the actual format. A missing legacy PDB file can lead to an mmCIF result even when the output name ends in .pdb. Read fallback.pdb.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "fallback.pdb"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pdb",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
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
                              "input": "pdb_resource"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pdb_resource"
                          },
                          "value": "pdb"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-fallback/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-fallback/result.json"
            ]
          },
          {
            "key": "cif",
            "label": "Retrieve mmCIF coordinates",
            "doc": "Request mmCIF explicitly for a coordinate file in that format.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "out"
              },
              {
                "input": "component"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request mmCIF explicitly for a coordinate file in that format. Read entry.cif.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "mmcif"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "entry.cif"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cif",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "mmcif"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-cif/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-cif/result.json"
            ]
          },
          {
            "key": "entry",
            "label": "Inspect entry metadata",
            "doc": "Retrieve structured metadata for the whole record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Retrieve structured metadata for the whole record. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "entry"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-entry",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "entry"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-entry/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-entry/result.json"
            ]
          },
          {
            "key": "assembly",
            "label": "Inspect assembly metadata",
            "doc": "Specify the assembly identifier in addition to the PDB accession.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Specify the assembly identifier in addition to the PDB accession. Read assembly.json.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "assembly"
                  },
                  {
                    "ref": {
                      "input": "component"
                    },
                    "value": "1"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "assembly.json"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assembly",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "assembly"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "component"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-assembly/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-assembly/result.json"
            ]
          },
          {
            "key": "polymer",
            "label": "Inspect a polymer entity",
            "doc": "Select polymer_entity and a numeric entity ID within the entry.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select polymer_entity and a numeric entity ID within the entry. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "polymer_entity"
                  },
                  {
                    "ref": {
                      "input": "component"
                    },
                    "value": "1"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-polymer",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "polymer_entity"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "component"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-polymer/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-polymer/result.json"
            ]
          },
          {
            "key": "chain",
            "label": "Inspect a polymer chain",
            "doc": "Select polymer_entity_instance and give its chain identifier.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select polymer_entity_instance and give its chain identifier. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "polymer_entity_instance"
                  },
                  {
                    "ref": {
                      "input": "component"
                    },
                    "value": "A"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-chain",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "polymer_entity_instance"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "component"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-chain/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-chain/result.json"
            ]
          },
          {
            "key": "publication",
            "label": "Read publication metadata",
            "doc": "Select pubmed for the entry. A missing resource can return zero with empty stdout.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              },
              {
                "input": "component"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "pdb_id"
              },
              {
                "input": "pdb_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select pubmed for the entry. A missing resource can return zero with empty stdout. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "pubmed"
                  }
                ]
              },
              {
                "key": "pdb-missing",
                "doc": "Select pubmed for the entry. A missing resource can return zero with empty stdout. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "pdb_id"
                    },
                    "value": "4HHB"
                  },
                  {
                    "ref": {
                      "input": "pdb_resource"
                    },
                    "value": "pubmed"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-publication",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "pdb_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "pdb_resource"
                      },
                      "value": "pubmed"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-publication/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-missing/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/pdb-publication/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/pdb-missing/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read text coordinates for PDB or mmCIF, or JSON for structured RCSB resources. Empty stdout may indicate that the resource was unavailable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_pdb.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/pdb/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#gene-set-enrichment",
      "class": "CommandLineTool",
      "label": "Test a gene list against an Enrichr library",
      "doc": "Submit gene symbols and a library name. The remote response determines enrichment statistics. The offline fixture supplies illustrative values. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "enrichr"
      ],
      "inputs": [
        {
          "id": "symbols",
          "label": "Gene symbols or identifiers",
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
          "doc": "Purpose: Select the genes to include in this expression or annotation query.\nValue: One symbol or supported gene identifier per item, in the supplied order.\nIf omitted: At least one gene is required.\nConditions: Use the identifier convention of the selected service. Mouse Ensembl version suffixes are retained in 8cube requests.\nExample: ACTB and GAPDH"
        },
        {
          "id": "library",
          "label": "Enrichr gene-set library",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-db",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the collection against which to test the input genes.\nValue: A library identifier or gget-supported keyword.\nIf omitted: The CLI requires a library.\nConditions: Library availability varies by species and Enrichr deployment. Choose a collection for the requested organism.\nExample: GO_Biological_Process_2023",
          "taffish:cli": {
            "origin": "local",
            "short": "-db",
            "long": "--database"
          }
        },
        {
          "id": "background_list",
          "label": "Background gene list",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-bkg_l",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Restrict enrichment to a supplied reference set.\nValue: One or more gene symbols or a comma-separated list. The CLI splits comma-delimited values.\nIf omitted: Use the collection background unless the bundled background is selected.\nConditions: A supplied list takes precedence over the bundled background option.\nExample: ACTB,GAPDH",
          "taffish:cli": {
            "origin": "local",
            "short": "-bkg_l",
            "long": "--background_list"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read one record per returned enrichment term, in JSON or CSV. Library and background affect the meaning of the result.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read one record per returned enrichment term, in JSON or CSV. Library and background affect the meaning of the result."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Predefined background, organism-specific services, identifier conversion and optional KEGG figure generation are outside these verified examples.",
          "Native options outside this form: -s/--species, -bkg/--background, -e/--ensembl, -e_b/--ensembl_bkg, -ko/--kegg_out, -kr/--kegg_rank, -g/--genes, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "symbols"
              },
              {
                "input": "library"
              },
              {
                "input": "background_list"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-symbols",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "symbols"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "symbols"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-library",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "library"
              }
            },
            "doc": "The CLI requires a library.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "library",
            "label": "Request enrichment against a library",
            "doc": "The result includes ranked terms, contributing genes and significance columns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbols"
              },
              {
                "input": "library"
              },
              {
                "input": "quiet"
              },
              {
                "input": "background_list"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "symbols"
              },
              {
                "input": "library"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "The result includes ranked terms, contributing genes and significance columns. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ACTB",
                      "GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "library"
                    },
                    "value": "GO_Biological_Process_2023"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-library",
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
                            "input": "symbols"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "symbols"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "library"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "background_list"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/enrich-terms/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/enrich-terms/result.json"
            ]
          },
          {
            "key": "background",
            "label": "Use an explicit background gene list",
            "doc": "Supply the assayed population as well as the query gene list to use the background endpoint.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "symbols"
              },
              {
                "input": "library"
              },
              {
                "input": "background_list"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "symbols"
              },
              {
                "input": "library"
              },
              {
                "input": "background_list"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the assayed population as well as the query gene list to use the background endpoint. Read terms.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "symbols"
                    },
                    "value": [
                      "ACTB"
                    ]
                  },
                  {
                    "ref": {
                      "input": "library"
                    },
                    "value": "GO_Biological_Process_2023"
                  },
                  {
                    "ref": {
                      "input": "background_list"
                    },
                    "value": [
                      "ACTB,GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "terms.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-background",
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
                            "input": "symbols"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "symbols"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "library"
                      }
                    },
                    {
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "background_list"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "background_list"
                          },
                          "min": 1
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/enrich-background/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/enrich-background/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read one record per returned enrichment term, in JSON or CSV. Library and background affect the meaning of the result.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_enrichr.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/enrichr/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#target-records",
      "class": "CommandLineTool",
      "label": "Read human target associations or baseline expression",
      "doc": "Query a human Ensembl gene ID. Association scores and tissue expression values come from different Open Targets resources. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "opentargets"
      ],
      "inputs": [
        {
          "id": "ens_id",
          "label": "Ensembl gene ID",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the gene whose annotations or associations should be returned.\nValue: One Ensembl stable gene identifier.\nIf omitted: The endpoint requires a gene ID.\nConditions: Association and expression resources return different table columns.\nExample: ENSG00000075624"
        },
        {
          "id": "target_resource",
          "label": "Open Targets resource",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "diseases",
                "drugs",
                "tractability",
                "pharmacogenetics",
                "expression",
                "depmap",
                "interactions"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-r"
          },
          "doc": "Purpose: Choose the association or evidence table to query.\nValue: diseases and drugs return associations, while tractability, pharmacogenetics, expression, depmap and interactions return resource-specific evidence.\nIf omitted: The default is diseases.\nConditions: Column names and available filters depend on the resource. For expression an absent limit can still be capped by the service's maximum page size.\nExample: expression",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--resource"
          }
        },
        {
          "id": "target_limit",
          "label": "Result row limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-l"
          },
          "doc": "Purpose: Limit the returned Open Targets rows.\nValue: An integer maximum row count.\nIf omitted: Use all available rows subject to the endpoint's page-size bound.\nConditions: For baseline expression a small explicit limit affects the requested page size.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--limit"
          }
        },
        {
          "id": "target_filter",
          "label": "Exact column filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep rows whose selected column equals the supplied value.\nValue: One COLUMN=VALUE pair. Nested result fields use dotted names.\nIf omitted: Apply no column filter.\nConditions: Gget limits rows before applying the filter. A matching row outside the limited slice cannot appear in the result. The native CLI also accepts repeated filters.\nExample: disease.id=EFO_0000274",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--filter"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read JSON records or a named CSV table. Different resources have different columns. Read the association score or expression value appropriate to this task.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read JSON records or a named CSV table. Different resources have different columns. Read the association score or expression value appropriate to this task."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "The form accepts a single column filter. Provider-specific availability and live biological results are outside the offline checks."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-ens_id",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "ens_id"
              }
            },
            "doc": "The endpoint requires a gene ID.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "associations",
            "label": "Read disease associations for a target",
            "doc": "Use the default diseases resource. The optional row limit is applied before filtering by column.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the default diseases resource. The optional row limit is applied before filtering by column. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "opentarget-filter",
                "doc": "Use the default diseases resource. The optional row limit is applied before filtering by column. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_filter"
                    },
                    "value": "disease.id=EFO:DEMO"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "opentarget-second",
                "doc": "Use the default diseases resource. The optional row limit is applied before filtering by column. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "diseases"
                  },
                  {
                    "ref": {
                      "input": "target_filter"
                    },
                    "value": "disease.id=EFO:SECOND"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "opentarget-limit-first",
                "doc": "Use the default diseases resource. The optional row limit is applied before filtering by column. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "diseases"
                  },
                  {
                    "ref": {
                      "input": "target_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "target_filter"
                    },
                    "value": "disease.id=EFO:SECOND"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-associations",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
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
                              "input": "target_resource"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "target_resource"
                          },
                          "value": "diseases"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/opentarget-diseases/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/opentarget-filter/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-second/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-limit-first/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/opentarget-diseases/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/opentarget-filter/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-second/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-limit-first/result.json"
            ]
          },
          {
            "key": "expression",
            "label": "Read baseline tissue expression",
            "doc": "Select expression for the tissue or cell-type biosample, summary values and their unit. A small requested limit also sets the GraphQL page size.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_filter"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select expression for the tissue or cell-type biosample, summary values and their unit. A small requested limit also sets the GraphQL page size. Read baseline.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "expression"
                  },
                  {
                    "ref": {
                      "input": "target_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "baseline.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-expression",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "expression"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-baseline/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-04/opentarget-baseline/result.json"
            ]
          },
          {
            "key": "drugs",
            "label": "Read linked drug records",
            "doc": "Select the drugs resource to read the provider's linked compound names and identifier fields.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the drugs resource to read the provider's linked compound names and identifier fields. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "drugs"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-drugs",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "drugs"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-drugs/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-drugs/result.json"
            ]
          },
          {
            "key": "tractability",
            "label": "Read tractability annotations",
            "doc": "Inspect the provider's modality, label and value fields.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the provider's modality, label and value fields. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "tractability"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tractability",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "tractability"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-tractability/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-tractability/result.json"
            ]
          },
          {
            "key": "pgx",
            "label": "Read pharmacogenetics annotations",
            "doc": "Select pharmacogenetics for existing annotation records and their evidence fields.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select pharmacogenetics for existing annotation records and their evidence fields. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "pharmacogenetics"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-pgx",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "pharmacogenetics"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-pharmacogenetics/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-pharmacogenetics/result.json"
            ]
          },
          {
            "key": "screens",
            "label": "Read DepMap screening records",
            "doc": "Gget flattens each nested screen into a row and preserves its tissue context.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Gget flattens each nested screen into a row and preserves its tissue context. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "depmap"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-screens",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "depmap"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-depmap/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-depmap/result.json"
            ]
          },
          {
            "key": "interactions",
            "label": "Read reported protein interactions",
            "doc": "Read partner identifiers and the provider's interaction count and score.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              },
              {
                "input": "quiet"
              },
              {
                "input": "target_limit"
              },
              {
                "input": "target_filter"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "ens_id"
              },
              {
                "input": "target_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read partner identifiers and the provider's interaction count and score. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ens_id"
                    },
                    "value": "ENSG00000075624"
                  },
                  {
                    "ref": {
                      "input": "target_resource"
                    },
                    "value": "interactions"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-interactions",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "ens_id"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "target_resource"
                      },
                      "value": "interactions"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-interactions/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/opentarget-interactions/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read JSON records or a named CSV table. Different resources have different columns. Read the association score or expression value appropriate to this task.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_opentargets.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/opentargets/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#protein-records",
      "class": "CommandLineTool",
      "label": "Read G2P residue annotations and isoform records",
      "doc": "Select a human gene, protein accession or both. Resolving a missing identifier queries UniProt. G2P returns the selected resource. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "g2p"
      ],
      "inputs": [
        {
          "id": "gene_optional",
          "label": "Gene symbol for G2P",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the protein's gene for this annotation lookup.\nValue: One gene symbol.\nIf omitted: If an accession is provided gget resolves the symbol through UniProt.\nConditions: A gene-only lookup selects a canonical reviewed human protein. Provide the accession explicitly when identity matters.\nExample: ACTB"
        },
        {
          "id": "accession",
          "label": "UniProt accession",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the protein entry to look up at Genomics 2 Proteins.\nValue: A UniProt accession, with the canonical isoform suffix when needed.\nIf omitted: With a gene symbol, gget resolves a canonical reviewed human accession.\nConditions: An isoform alignment needs the canonical and alternate accession identities.\nExample: P60709",
          "taffish:cli": {
            "origin": "local",
            "short": "-u",
            "long": "--uniprot_id"
          }
        },
        {
          "id": "g2p_resource",
          "label": "G2P resource",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "features",
                "map",
                "alignment"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-r"
          },
          "doc": "Purpose: Select residue annotations, the gene-to-structure map or an isoform alignment.\nValue: features returns residue rows. The map option returns gene/transcript/structure links. The alignment option compares canonical and alternate isoforms.\nIf omitted: Use features.\nConditions: The map has no per-residue filter. The alignment needs a second isoform.\nExample: map",
          "taffish:cli": {
            "origin": "local",
            "short": "-r",
            "long": "--resource"
          }
        },
        {
          "id": "alt_isoform",
          "label": "Alternative isoform accession",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Identify the alternate isoform to align to the canonical entry.\nValue: An isoform-specific UniProt accession.\nIf omitted: An alignment requires the alternate isoform.\nConditions: Only use with the alignment resource.\nExample: P01130-2",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--isoform"
          }
        },
        {
          "id": "residues",
          "label": "Residue positions",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--residues",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the existing residue-level rows to display.\nValue: Comma-separated positive positions or inclusive ascending ranges.\nIf omitted: Keep all returned residues.\nConditions: Available for features and alignment. The map has no residue rows. Source tables lacking residueId may be returned unfiltered with a warning.\nExample: 1-2",
          "taffish:cli": {
            "origin": "local",
            "long": "--residues"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read JSON or CSV rows. Feature results carry residue identifiers, structure maps may contain lists of PDB IDs, and alignments relate positions between isoforms.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read JSON or CSV rows. Feature results carry residue identifiers, structure maps may contain lists of PDB IDs, and alignments relate positions between isoforms."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "gene_optional"
              },
              {
                "input": "accession"
              },
              {
                "input": "g2p_resource"
              },
              {
                "input": "alt_isoform"
              },
              {
                "input": "residues"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "gene-or-protein",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "gene_optional"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "accession"
                  }
                }
              ]
            },
            "doc": "Supply a gene symbol or UniProt accession.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "canonical-for-alignment",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "accession"
              }
            },
            "doc": "Provide the canonical isoform explicitly.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "g2p_resource"
              },
              "value": "alignment"
            }
          },
          {
            "key": "alternative-for-alignment",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "alt_isoform"
              }
            },
            "doc": "Provide the alternative isoform accession.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "g2p_resource"
              },
              "value": "alignment"
            }
          },
          {
            "key": "no-residues-for-map",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "residues"
                }
              }
            },
            "doc": "Map records have no residue selection.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "g2p_resource"
              },
              "value": "map"
            }
          }
        ],
        "scenarios": [
          {
            "key": "features",
            "label": "Read annotations for selected residues",
            "doc": "Give a gene or accession, optionally with one-based residue numbers or ranges.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gene_optional"
              },
              {
                "input": "residues"
              },
              {
                "input": "quiet"
              },
              {
                "input": "accession"
              },
              {
                "input": "g2p_resource"
              },
              {
                "input": "alt_isoform"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give a gene or accession, optionally with one-based residue numbers or ranges. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene_optional"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "residues"
                    },
                    "value": "1-2"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-features",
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
                              "input": "g2p_resource"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "g2p_resource"
                          },
                          "value": "features"
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "gene_optional"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "accession"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/g2p-features/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/g2p-features/result.json"
            ]
          },
          {
            "key": "map",
            "label": "Map a protein to transcript and structure records",
            "doc": "Supply an identifier, select map, and read the transcript and parsed structure identifiers.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "accession"
              },
              {
                "input": "g2p_resource"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gene_optional"
              },
              {
                "input": "alt_isoform"
              },
              {
                "input": "residues"
              }
            ],
            "common": [
              {
                "input": "g2p_resource"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply an identifier, select map, and read the transcript and parsed structure identifiers. Read map.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "accession"
                    },
                    "value": "P60709"
                  },
                  {
                    "ref": {
                      "input": "g2p_resource"
                    },
                    "value": "map"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "map.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-map",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "g2p_resource"
                      },
                      "value": "map"
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "residues"
                        }
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "gene_optional"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "accession"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/g2p-map/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/g2p-map/result.json"
            ]
          },
          {
            "key": "alignment",
            "label": "Read the residue mapping between two isoforms",
            "doc": "Enter the canonical and alternative accessions explicitly, and select alignment.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gene_optional"
              },
              {
                "input": "accession"
              },
              {
                "input": "g2p_resource"
              },
              {
                "input": "alt_isoform"
              },
              {
                "input": "quiet"
              },
              {
                "input": "residues"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "accession"
              },
              {
                "input": "g2p_resource"
              },
              {
                "input": "alt_isoform"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Enter the canonical and alternative accessions explicitly, and select alignment. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene_optional"
                    },
                    "value": "LDLR"
                  },
                  {
                    "ref": {
                      "input": "accession"
                    },
                    "value": "P01130-1"
                  },
                  {
                    "ref": {
                      "input": "g2p_resource"
                    },
                    "value": "alignment"
                  },
                  {
                    "ref": {
                      "input": "alt_isoform"
                    },
                    "value": "P01130-2"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-alignment",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "g2p_resource"
                      },
                      "value": "alignment"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "accession"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alt_isoform"
                      }
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "gene_optional"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "accession"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/g2p-ldlr/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/g2p-ldlr/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read JSON or CSV rows. Feature results carry residue identifiers, structure maps may contain lists of PDB IDs, and alignments relate positions between isoforms.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_g2p.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/g2p/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#search-local-cosmic",
      "class": "CommandLineTool",
      "label": "Search an existing COSMIC table",
      "doc": "Use a locally supplied, compatible COSMIC TSV. Query a symbol or accession, optionally selecting its table layout. The fixtures contain only invented rows.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "cosmic"
      ],
      "inputs": [
        {
          "id": "term",
          "label": "Local lookup term",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select an exact gene, accession or other identifier from the local COSMIC table.\nValue: One term, interpreted case-insensitively according to the selected columns.\nIf omitted: A lookup requires a search term.\nConditions: Identifier matching depends on the project schema. Versionless accessions can match versioned entries.\nExample: ACTB"
        },
        {
          "id": "cosmic_table",
          "label": "Existing COSMIC-format table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-ctp",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read an already available tab-separated file with project-specific column names.\nValue: A local TSV with an appropriate gene, accession or identifier column.\nIf omitted: A local search requires a readable table.\nConditions: The examples use tiny invented rows. A real dataset is supplied by its authorized provider.\nExample: CancerMutationCensus_AllData_demo.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-ctp",
            "long": "--cosmic_tsv_path"
          }
        },
        {
          "id": "cosmic_project",
          "label": "COSMIC table schema",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "cancer",
                "cancer_example",
                "census",
                "cell_line",
                "resistance",
                "genome_screen",
                "targeted_screen"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-cp"
          },
          "doc": "Purpose: Select the column conventions of the supplied file.\nValue: cancer and cancer_example use the mutation-census header. Other selections use their corresponding gene or sample headers.\nIf omitted: A file with CancerMutationCensus_AllData in its path selects cancer. With other file paths the program uses its other-project branch.\nConditions: The table must contain at least one searchable column for the selected project.\nExample: census",
          "taffish:cli": {
            "origin": "local",
            "short": "-cp",
            "long": "--cosmic_project"
          }
        },
        {
          "id": "cosmic_limit",
          "label": "Maximum matching rows",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-l"
          },
          "doc": "Purpose: Return the first matching rows up to this count.\nValue: An integer row count.\nIf omitted: The CLI selects up to 100 matches.\nConditions: The native search preserves matching table order before applying the limit.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--limit"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "cosmic_out",
          "label": "Existing result directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 6,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write a report named from the project and search term.\nValue: A directory name. A single dot selects the working directory.\nIf omitted: Write JSON or CSV to stdout.\nConditions: In local search mode a new final directory may not be created. The tested working directory exists. Choose a term suitable for a filename.\nExample: Use . to save the generated report.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read matching rows and their original data columns as JSON or CSV. When an existing output directory is supplied, the release names a file in that directory.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "An unmatched term or a missing destination directory produced a nonzero exit. Use the selected project columns and an existing writable directory.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_cosmic_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Existing result directory",
          "doc": "Write a report named from the project and search term. In local search mode a new final directory may not be created. The tested working directory exists. Choose a term suitable for a filename. CWL collects matching files in the working directory or one child.",
          "outputBinding": {
            "glob": [
              "gget_cosmic_*.csv",
              "gget_cosmic_*.json",
              "*/gget_cosmic_*.csv",
              "*/gget_cosmic_*.json"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read matching rows and their original data columns as JSON or CSV. When an existing output directory is supplied, the release names a file in that directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unmatched term or a missing destination directory produced a nonzero exit. Use the selected project columns and an existing writable directory."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Account-based downloads, preparation of databases and other table layouts are outside the local search examples.",
          "Native options outside this form: -d/--download_cosmic, -cv/--cosmic_version, -gv/--grch_version, --email, --password, -gm/--gget_mutate, --keep_genome_info, --remove_duplicates, --seq_id_column, --mutation_column, --mut_id_column."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "term"
              },
              {
                "input": "cosmic_table"
              },
              {
                "input": "cosmic_project"
              },
              {
                "input": "cosmic_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "cosmic_out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-term",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "term"
              }
            },
            "doc": "A lookup requires a search term.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-cosmic_table",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cosmic_table"
              }
            },
            "doc": "A local search requires a readable table.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "read",
            "label": "Read matching table rows",
            "doc": "Use an exact search term. Matching is case-insensitive and an accession can omit its version. An unknown term can cause an error.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "term"
              },
              {
                "input": "cosmic_table"
              },
              {
                "input": "quiet"
              },
              {
                "input": "cosmic_project"
              },
              {
                "input": "cosmic_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "cosmic_out"
              }
            ],
            "common": [
              {
                "input": "term"
              },
              {
                "input": "cosmic_table"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use an exact search term. Matching is case-insensitive and an accession can omit its version. An unknown term can cause an error. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "term"
                    },
                    "value": "actb"
                  },
                  {
                    "ref": {
                      "input": "cosmic_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "CancerMutationCensus_AllData_demo.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cosmic-limit",
                "doc": "Use an exact search term. Matching is case-insensitive and an accession can omit its version. An unknown term can cause an error. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "term"
                    },
                    "value": "ENST00000331789"
                  },
                  {
                    "ref": {
                      "input": "cosmic_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "CancerMutationCensus_AllData_demo.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "cosmic_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cosmic-table",
                "doc": "Use an exact search term. Matching is case-insensitive and an accession can omit its version. An unknown term can cause an error. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "term"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "cosmic_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene-census.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "cosmic_project"
                    },
                    "value": "census"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "term"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cosmic_table"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "cosmic_out"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-cancer/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-limit/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-table/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-cosmic_out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-cancer/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-limit/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-01/cosmic-table/result.json"
            ]
          },
          {
            "key": "save",
            "label": "Save local search results",
            "doc": "Provide an existing writable output directory. The release constructs its own filename from the project and query.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "term"
              },
              {
                "input": "cosmic_table"
              },
              {
                "input": "cosmic_project"
              },
              {
                "input": "csv"
              },
              {
                "input": "cosmic_out"
              },
              {
                "input": "quiet"
              },
              {
                "input": "cosmic_limit"
              }
            ],
            "common": [
              {
                "input": "term"
              },
              {
                "input": "cosmic_table"
              },
              {
                "input": "cosmic_out"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide an existing writable output directory. The release constructs its own filename from the project and query. Read gget_cosmic_cancer_ACTB.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "term"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "cosmic_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "CancerMutationCensus_AllData_demo.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "cosmic_project"
                    },
                    "value": "cancer"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cosmic_out"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "cosmic-save-json",
                "doc": "Provide an existing writable output directory. The release constructs its own filename from the project and query. Read gget_cosmic_census_ACTB.json.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "term"
                    },
                    "value": "ACTB"
                  },
                  {
                    "ref": {
                      "input": "cosmic_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "gene-census.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "cosmic_project"
                    },
                    "value": "census"
                  },
                  {
                    "ref": {
                      "input": "cosmic_out"
                    },
                    "value": "."
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "term"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cosmic_table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cosmic_out"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-02/cosmic-save-csv/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-02/cosmic-save-json/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-cosmic_out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-02/cosmic-save-csv/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/extra-02/cosmic-save-json/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read matching rows and their original data columns as JSON or CSV. When an existing output directory is supplied, the release names a file in that directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An unmatched term or a missing destination directory produced a nonzero exit. Use the selected project columns and an existing writable directory.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-cosmic_out",
            "label": "Existing result directory",
            "doc": "Write a report named from the project and search term. In local search mode a new final directory may not be created. The tested working directory exists. Choose a term suitable for a filename. CWL collects matching files in the working directory or one child.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cosmic.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cosmic/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "cosmic_out"
              }
            },
            "output": "result_cosmic_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#study-heatmap",
      "class": "CommandLineTool",
      "label": "Draw a heatmap from cached study tables",
      "doc": "Stage a prepared cBioPortal cache and choose study IDs and gene symbols. The release can plot compatible local data without bravado. The study-search command requires that dependency.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "cbio",
        "plot"
      ],
      "inputs": [
        {
          "id": "studies",
          "label": "Study directories",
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
            "prefix": "-s",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Select study IDs under the local cBioPortal cache.\nValue: One or more study directory names, each supplied as a separate argument.\nIf omitted: The plot requires at least one study.\nConditions: Each selected directory must contain the expected tab-separated study files for an offline run.\nExample: demo_study",
          "taffish:cli": {
            "origin": "local",
            "short": "-s",
            "long": "--study_ids"
          }
        },
        {
          "id": "plot_genes",
          "label": "Genes for the heatmap",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-g",
            "valueFrom": "$(tf_words_v1(self))"
          },
          "doc": "Purpose: Choose the rows to display on the heatmap.\nValue: One or more gene symbols in the studies. The native CLI also accepts Ensembl IDs.\nIf omitted: At least one gene is required.\nConditions: The offline example uses symbols already present in the mutation and copy-number tables. ID mapping can require an external lookup.\nExample: ACTB and GAPDH",
          "taffish:cli": {
            "origin": "local",
            "short": "-g",
            "long": "--genes"
          }
        },
        {
          "id": "cache",
          "label": "Study cache",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-dd",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the existing study files from this directory.\nValue: A directory with one subdirectory per study ID, holding mutations.txt, cna.txt, sv.txt, clinical_patient.txt and clinical_sample.txt.\nIf omitted: The native default is gget_cbio_cache in the working directory. This offline form requires an explicit cache.\nConditions: Remove leading comment lines from a working copy of mutations.txt before staging it read-only. Gget otherwise tries to rewrite that file. Missing tables can trigger downloads.\nExample: cbio-cache",
          "taffish:cli": {
            "origin": "local",
            "short": "-dd",
            "long": "--data_dir"
          }
        },
        {
          "id": "stratify",
          "label": "Heatmap grouping",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "tissue",
                "cancer_type",
                "cancer_type_detailed",
                "study_id",
                "sample"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-st"
          },
          "doc": "Purpose: Group columns by sample or by the specified study annotation.\nValue: sample uses sample identifiers. Other levels aggregate across samples.\nIf omitted: Use tissue.\nConditions: Sample-level grouping is required for raw copy numbers or consequence classes. The grouping needs matching metadata in each study.\nExample: sample",
          "taffish:cli": {
            "origin": "local",
            "short": "-st",
            "long": "--stratification"
          }
        },
        {
          "id": "variation",
          "label": "Heatmap measurement",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "mutation_occurrences",
                "cna_nonbinary",
                "sv_occurrences",
                "cna_occurrences",
                "Consequence"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-vt"
          },
          "doc": "Purpose: Choose the value rendered in each heatmap cell.\nValue: Choose event counts, copy numbers or consequence categories.\nIf omitted: Use mutation_occurrences.\nConditions: cna_nonbinary and Consequence require sample grouping. For some count plots a constant range across grouped records prevents figure generation.\nExample: mutation_occurrences",
          "taffish:cli": {
            "origin": "local",
            "short": "-vt",
            "long": "--variation_type"
          }
        },
        {
          "id": "plot_filter",
          "label": "Study record filter",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-f",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Restrict the records passed to the heatmap.\nValue: A column name, a colon and its value, as one argument.\nIf omitted: Use the available records across the selected studies.\nConditions: For raw copy numbers the filter must select study_id and name a study present in the cache. Other category/value pairs are available for appropriate measurements.\nExample: study_id:demo_study",
          "taffish:cli": {
            "origin": "local",
            "short": "-f",
            "long": "--filter"
          }
        },
        {
          "id": "figure_dir",
          "label": "Figure directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 7,
            "prefix": "-fd",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Place the plotted figure under this working-directory location.\nValue: A writable relative directory name.\nIf omitted: Gget creates gget_cbio_figures in the working directory.\nConditions: Use a distinct relative directory and a relative figure filename.\nExample: charts",
          "taffish:cli": {
            "origin": "local",
            "short": "-fd",
            "long": "--figure_dir"
          }
        },
        {
          "id": "figure_name",
          "label": "Figure filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-fn",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the image name under the figure directory.\nValue: A basename with a supported graphics extension.\nIf omitted: Gget derives a filename from study, measurement and grouping.\nConditions: The extension selects the figure format. The examples verify PNG.\nExample: plot.png",
          "taffish:cli": {
            "origin": "local",
            "short": "-fn",
            "long": "--filename"
          }
        },
        {
          "id": "plot_title",
          "label": "Heatmap title",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the title printed on the resulting figure.\nValue: One string, which may include spaces.\nIf omitted: Gget generates the title.\nConditions: The title changes the plotted annotation. Result location is determined by the figure directory and filename.\nExample: Anonymous profiles",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--title"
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
            "position": 10,
            "prefix": "-dpi"
          },
          "doc": "Purpose: Select the resolution used when saving the heatmap.\nValue: An integer number of dots per inch.\nIf omitted: Save the figure at 100 dpi.\nConditions: Use a positive value appropriate for the output size.\nExample: 72",
          "taffish:cli": {
            "origin": "local",
            "short": "-dpi",
            "long": "--dpi"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A successful plot writes an image under the figure directory. Inspect the image even if stdout is empty.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "A constant range can make the count heatmap fail. Missing files can trigger a network request. Read the diagnostics and verify that the requested figure exists.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_figure_dir",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Figure directory",
          "doc": "Place the plotted figure under this working-directory location. Use a distinct relative directory and a relative figure filename. CWL collects PNG, PDF and SVG files in one immediate subdirectory.",
          "outputBinding": {
            "glob": [
              "*/*.png",
              "*/*.pdf",
              "*/*.svg"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "A successful plot writes an image under the figure directory. Inspect the image even if stdout is empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A constant range can make the count heatmap fail. Missing files can trigger a network request. Read the diagnostics and verify that the requested figure exists."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Interactive display and automatic downloads are outside the cached examples. With study-level count aggregation, a constant color range can prevent the plot from being saved.",
          "Native options outside this form: -nc/--no_confirm, -sh/--show."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "variation"
              },
              {
                "input": "plot_filter"
              },
              {
                "input": "figure_dir"
              },
              {
                "input": "figure_name"
              },
              {
                "input": "plot_title"
              },
              {
                "input": "dpi"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-studies",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "studies"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "studies"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "The plot requires at least one study.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-plot_genes",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "plot_genes"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "plot_genes"
                  },
                  "min": 1
                }
              ]
            },
            "doc": "At least one gene is required.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "need-cache",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "cache"
              }
            },
            "doc": "The native default is gget_cbio_cache in the working directory. This offline form requires an explicit cache.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "sample-measures",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "stratify"
              },
              "value": "sample"
            },
            "doc": "Raw copy numbers and consequence classes are defined per sample.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "variation"
                  },
                  "value": "cna_nonbinary"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "variation"
                  },
                  "value": "Consequence"
                }
              ]
            }
          },
          {
            "key": "copy-study-filter",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "plot_filter"
              }
            },
            "doc": "Select study_id and a staged study for raw copy numbers.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "variation"
              },
              "value": "cna_nonbinary"
            }
          }
        ],
        "scenarios": [
          {
            "key": "sample",
            "label": "Compare event counts by sample",
            "doc": "Select sample grouping and inspect the named heatmap inside the figure directory.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "figure_dir"
              },
              {
                "input": "figure_name"
              },
              {
                "input": "dpi"
              },
              {
                "input": "quiet"
              },
              {
                "input": "variation"
              },
              {
                "input": "plot_filter"
              },
              {
                "input": "plot_title"
              }
            ],
            "common": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample grouping and inspect the named heatmap inside the figure directory. Read charts/plot.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "studies"
                    },
                    "value": [
                      "demo_study"
                    ]
                  },
                  {
                    "ref": {
                      "input": "plot_genes"
                    },
                    "value": [
                      "ACTB",
                      "GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "cbio-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "stratify"
                    },
                    "value": "sample"
                  },
                  {
                    "ref": {
                      "input": "figure_dir"
                    },
                    "value": "charts"
                  },
                  {
                    "ref": {
                      "input": "figure_name"
                    },
                    "value": "plot.png"
                  },
                  {
                    "ref": {
                      "input": "dpi"
                    },
                    "value": 72
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sample",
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
                            "input": "studies"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "studies"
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
                            "input": "plot_genes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "plot_genes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cache"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "stratify"
                      },
                      "value": "sample"
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "not",
                          "arg": {
                            "op": "defined",
                            "ref": {
                              "input": "variation"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "variation"
                          },
                          "value": "mutation_occurrences"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/cbio-sample-plot/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-figure_dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-01/cbio-sample-plot/result.json"
            ]
          },
          {
            "key": "classes",
            "label": "Compare consequence categories by sample",
            "doc": "Choose Consequence for categorical labels and use sample grouping.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "variation"
              },
              {
                "input": "figure_dir"
              },
              {
                "input": "figure_name"
              },
              {
                "input": "quiet"
              },
              {
                "input": "plot_filter"
              },
              {
                "input": "plot_title"
              },
              {
                "input": "dpi"
              }
            ],
            "common": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "variation"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose Consequence for categorical labels and use sample grouping. Read figures/categories.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "studies"
                    },
                    "value": [
                      "demo_study"
                    ]
                  },
                  {
                    "ref": {
                      "input": "plot_genes"
                    },
                    "value": [
                      "ACTB",
                      "GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "cbio-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "stratify"
                    },
                    "value": "sample"
                  },
                  {
                    "ref": {
                      "input": "variation"
                    },
                    "value": "Consequence"
                  },
                  {
                    "ref": {
                      "input": "figure_dir"
                    },
                    "value": "figures"
                  },
                  {
                    "ref": {
                      "input": "figure_name"
                    },
                    "value": "categories.png"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classes",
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
                            "input": "studies"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "studies"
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
                            "input": "plot_genes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "plot_genes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cache"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "stratify"
                      },
                      "value": "sample"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "variation"
                      },
                      "value": "Consequence"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/cbio-consequence/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-figure_dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/cbio-consequence/result.json"
            ]
          },
          {
            "key": "copy",
            "label": "Compare raw copy numbers for one study",
            "doc": "Select sample grouping, cna_nonbinary and a study_id filter naming one staged study.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "variation"
              },
              {
                "input": "plot_filter"
              },
              {
                "input": "plot_title"
              },
              {
                "input": "quiet"
              },
              {
                "input": "figure_dir"
              },
              {
                "input": "figure_name"
              },
              {
                "input": "dpi"
              }
            ],
            "common": [
              {
                "input": "studies"
              },
              {
                "input": "plot_genes"
              },
              {
                "input": "cache"
              },
              {
                "input": "stratify"
              },
              {
                "input": "variation"
              },
              {
                "input": "plot_filter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select sample grouping, cna_nonbinary and a study_id filter naming one staged study. Read gget_cbio_figures/Heatmap_sample_demo_study.png.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "studies"
                    },
                    "value": [
                      "demo_study"
                    ]
                  },
                  {
                    "ref": {
                      "input": "plot_genes"
                    },
                    "value": [
                      "ACTB",
                      "GAPDH"
                    ]
                  },
                  {
                    "ref": {
                      "input": "cache"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "cbio-cache"
                    }
                  },
                  {
                    "ref": {
                      "input": "stratify"
                    },
                    "value": "sample"
                  },
                  {
                    "ref": {
                      "input": "variation"
                    },
                    "value": "cna_nonbinary"
                  },
                  {
                    "ref": {
                      "input": "plot_filter"
                    },
                    "value": "study_id:demo_study"
                  },
                  {
                    "ref": {
                      "input": "plot_title"
                    },
                    "value": "Anonymous profiles"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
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
                      "op": "all",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "studies"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "studies"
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
                            "input": "plot_genes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "plot_genes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cache"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "stratify"
                      },
                      "value": "sample"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "variation"
                      },
                      "value": "cna_nonbinary"
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "plot_filter"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-03/cbio-raw-filtered/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-figure_dir"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-03/cbio-raw-filtered/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A successful plot writes an image under the figure directory. Inspect the image even if stdout is empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A constant range can make the count heatmap fail. Missing files can trigger a network request. Read the diagnostics and verify that the requested figure exists.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-figure_dir",
            "label": "Figure directory",
            "doc": "Place the plotted figure under this working-directory location. Use a distinct relative directory and a relative figure filename. CWL collects PNG, PDF and SVG files in one immediate subdirectory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_cbio.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/cbio-plot/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "output": "result_figure_dir"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#blast-file",
      "class": "CommandLineTool",
      "label": "Search NCBI BLAST with one FASTA record",
      "doc": "Submit one sequence to NCBI BLAST and poll the request ID. A FASTA contributes its first record. A live run requires the NCBI service. The offline example exercises request construction, polling and parsing against a recorded test response. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "blast"
      ],
      "inputs": [
        {
          "id": "sequence_file",
          "label": "Sequence query file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the first sequence from a local FASTA to submit for a database alignment.\nValue: One named FASTA with the .fa or supported .txt spelling.\nIf omitted: This input form needs a file.\nConditions: Only the first record is used. Inspect which sequence it contains before a real external query.\nExample: nucleotides.fa"
        },
        {
          "id": "program",
          "label": "NCBI BLAST program",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blastn",
                "blastp",
                "blastx",
                "tblastn",
                "tblastx"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-p"
          },
          "doc": "Purpose: Select the query and subject comparison performed by NCBI.\nValue: blastn compares nucleotides, blastp proteins, blastx translates the query, tblastn translates the subject, and tblastx translates both.\nIf omitted: Gget selects a program based on query alphabet.\nConditions: Select a compatible target database. Live requests may queue or return no significant match.\nExample: blastn",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--program"
          }
        },
        {
          "id": "blast_db",
          "label": "NCBI database",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "nt",
                "nr",
                "refseq_rna",
                "refseq_protein",
                "swissprot",
                "pdbaa",
                "pdbnt"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-db"
          },
          "doc": "Purpose: Choose the reference collection searched by the selected BLAST program.\nValue: nt and nr are broad collections. Select refseq_rna or refseq_protein for RefSeq. swissprot, pdbaa and pdbnt select the corresponding curated or structure-derived data.\nIf omitted: Gget chooses its default nucleotide or protein database.\nConditions: The query is submitted to the remote NCBI service in a live run.\nExample: refseq_rna",
          "taffish:cli": {
            "origin": "local",
            "short": "-db",
            "long": "--database"
          }
        },
        {
          "id": "blast_limit",
          "label": "Maximum BLAST hits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-l"
          },
          "doc": "Purpose: Set the maximum number of hits requested from the remote search.\nValue: An integer hit count.\nIf omitted: Request up to 50 hits.\nConditions: A request can return fewer rows or no result.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--limit"
          }
        },
        {
          "id": "expect",
          "label": "Expectation threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-e"
          },
          "doc": "Purpose: Set the BLAST E-value threshold passed in the request.\nValue: A numeric expectation value.\nIf omitted: The CLI default is 10.\nConditions: The requested program, database and other search settings also influence which rows are returned.\nExample: 0.01",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--expect"
          }
        },
        {
          "id": "low_complexity",
          "label": "Low-complexity filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-lcf"
          },
          "doc": "Purpose: Turn on low-complexity filtering for the NCBI request.\nValue: A switch taking no value.\nIf omitted: The wrapper leaves this filter off.\nConditions: Use the intended setting when comparing requests to results from another BLAST client.\nExample: Enable to request low-complexity filtering.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lcf",
            "long": "--low_comp_filt"
          }
        },
        {
          "id": "no_megablast",
          "label": "Disable megablast",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-mbo"
          },
          "doc": "Purpose: Turn off the megablast request setting for nucleotide searches.\nValue: A switch taking no value.\nIf omitted: The CLI normally requests megablast for a suitable nucleotide search.\nConditions: Select a compatible BLAST program. This option does not provide a replacement database.\nExample: Enable for the standard nucleotide-search setting.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mbo",
            "long": "--megablast_off"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -seq/--sequence, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "sequence_file"
              },
              {
                "input": "program"
              },
              {
                "input": "blast_db"
              },
              {
                "input": "blast_limit"
              },
              {
                "input": "expect"
              },
              {
                "input": "low_complexity"
              },
              {
                "input": "no_megablast"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-sequence_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sequence_file"
              }
            },
            "doc": "This input form needs a file.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matches",
            "label": "Search NCBI BLAST with one FASTA record",
            "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequence_file"
              },
              {
                "input": "blast_limit"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              },
              {
                "input": "program"
              },
              {
                "input": "blast_db"
              },
              {
                "input": "expect"
              },
              {
                "input": "low_complexity"
              },
              {
                "input": "no_megablast"
              }
            ],
            "common": [
              {
                "input": "sequence_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available. Read hits.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotides.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "blast_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "hits.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blast-search-settings",
                "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotides.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": "blastn"
                  },
                  {
                    "ref": {
                      "input": "blast_db"
                    },
                    "value": "refseq_rna"
                  },
                  {
                    "ref": {
                      "input": "blast_limit"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "expect"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "low_complexity"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_megablast"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matches",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sequence_file"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-file/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/blast-search-settings/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-file/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/supplement-02/blast-search-settings/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#blast-literal",
      "class": "CommandLineTool",
      "label": "Search NCBI BLAST with a sequence string",
      "doc": "Submit one sequence to NCBI BLAST and poll the request ID. A FASTA contributes its first record. A live run requires the NCBI service. The offline example exercises request construction, polling and parsing against a recorded test response. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "blast"
      ],
      "inputs": [
        {
          "id": "sequence_text",
          "label": "Literal sequence query",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply one query sequence directly for a database alignment.\nValue: One unwrapped nucleotide or amino-acid sequence.\nIf omitted: This input form needs one sequence.\nConditions: Live service use transfers that sequence to the selected public endpoint. The checked fixture was processed offline.\nExample: Use the anonymous nucleotide string in the example."
        },
        {
          "id": "program",
          "label": "NCBI BLAST program",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "blastn",
                "blastp",
                "blastx",
                "tblastn",
                "tblastx"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-p"
          },
          "doc": "Purpose: Select the query and subject comparison performed by NCBI.\nValue: blastn compares nucleotides, blastp proteins, blastx translates the query, tblastn translates the subject, and tblastx translates both.\nIf omitted: Gget selects a program based on query alphabet.\nConditions: Select a compatible target database. Live requests may queue or return no significant match.\nExample: blastn",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--program"
          }
        },
        {
          "id": "blast_db",
          "label": "NCBI database",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "nt",
                "nr",
                "refseq_rna",
                "refseq_protein",
                "swissprot",
                "pdbaa",
                "pdbnt"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-db"
          },
          "doc": "Purpose: Choose the reference collection searched by the selected BLAST program.\nValue: nt and nr are broad collections. Select refseq_rna or refseq_protein for RefSeq. swissprot, pdbaa and pdbnt select the corresponding curated or structure-derived data.\nIf omitted: Gget chooses its default nucleotide or protein database.\nConditions: The query is submitted to the remote NCBI service in a live run.\nExample: refseq_rna",
          "taffish:cli": {
            "origin": "local",
            "short": "-db",
            "long": "--database"
          }
        },
        {
          "id": "blast_limit",
          "label": "Maximum BLAST hits",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-l"
          },
          "doc": "Purpose: Set the maximum number of hits requested from the remote search.\nValue: An integer hit count.\nIf omitted: Request up to 50 hits.\nConditions: A request can return fewer rows or no result.\nExample: 1",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--limit"
          }
        },
        {
          "id": "expect",
          "label": "Expectation threshold",
          "type": [
            "null",
            "float"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-e"
          },
          "doc": "Purpose: Set the BLAST E-value threshold passed in the request.\nValue: A numeric expectation value.\nIf omitted: The CLI default is 10.\nConditions: The requested program, database and other search settings also influence which rows are returned.\nExample: 0.01",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--expect"
          }
        },
        {
          "id": "low_complexity",
          "label": "Low-complexity filtering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-lcf"
          },
          "doc": "Purpose: Turn on low-complexity filtering for the NCBI request.\nValue: A switch taking no value.\nIf omitted: The wrapper leaves this filter off.\nConditions: Use the intended setting when comparing requests to results from another BLAST client.\nExample: Enable to request low-complexity filtering.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lcf",
            "long": "--low_comp_filt"
          }
        },
        {
          "id": "no_megablast",
          "label": "Disable megablast",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-mbo"
          },
          "doc": "Purpose: Turn off the megablast request setting for nucleotide searches.\nValue: A switch taking no value.\nIf omitted: The CLI normally requests megablast for a suitable nucleotide search.\nConditions: Select a compatible BLAST program. This option does not provide a replacement database.\nExample: Enable for the standard nucleotide-search setting.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mbo",
            "long": "--megablast_off"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 9,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -seq/--sequence, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "sequence_text"
              },
              {
                "input": "program"
              },
              {
                "input": "blast_db"
              },
              {
                "input": "blast_limit"
              },
              {
                "input": "expect"
              },
              {
                "input": "low_complexity"
              },
              {
                "input": "no_megablast"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-sequence_text",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sequence_text"
              }
            },
            "doc": "This input form needs one sequence.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matches",
            "label": "Search NCBI BLAST with a sequence string",
            "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequence_text"
              },
              {
                "input": "program"
              },
              {
                "input": "blast_db"
              },
              {
                "input": "blast_limit"
              },
              {
                "input": "quiet"
              },
              {
                "input": "expect"
              },
              {
                "input": "low_complexity"
              },
              {
                "input": "no_megablast"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "sequence_text"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_text"
                    },
                    "value": "AGCTACGTCGATCAAGTACGTCGATTCGGATAGCTCGATGACCT"
                  },
                  {
                    "ref": {
                      "input": "program"
                    },
                    "value": "blastn"
                  },
                  {
                    "ref": {
                      "input": "blast_db"
                    },
                    "value": "refseq_rna"
                  },
                  {
                    "ref": {
                      "input": "blast_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "blast-no-hits",
                "doc": "Read the hit table. A search with no matching hits can leave stdout empty. A named destination receives the formatted results when available. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_text"
                    },
                    "value": "AGCTACGTCGATCAAGTACGTCGATTCGGATAGCTCGATGACCT"
                  },
                  {
                    "ref": {
                      "input": "blast_limit"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matches",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sequence_text"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-literal/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-no-hits/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-literal/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-02/blast-no-hits/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Hits are parsed into JSON or CSV. On a no-hit response the release can return with a diagnostic and no data.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blast.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blast/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#blat-file",
      "class": "CommandLineTool",
      "label": "Locate a FASTA record on a UCSC assembly",
      "doc": "Map a single sequence to a UCSC assembly with BLAT. A FASTA contributes its first record. The example exercises request construction and response parsing with a local test response. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "blat"
      ],
      "inputs": [
        {
          "id": "sequence_file",
          "label": "Sequence query file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the first sequence from a local FASTA to submit for a database alignment.\nValue: One named FASTA with the .fa or supported .txt spelling.\nIf omitted: This input form needs a file.\nConditions: Only the first record is used. Inspect which sequence it contains before a real external query.\nExample: nucleotides.fa"
        },
        {
          "id": "assembly",
          "label": "UCSC reference assembly",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the UCSC genome against which to map the query.\nValue: A short assembly name or supported species alias.\nIf omitted: The CLI selects human, mapped to hg38.\nConditions: The aliases mouse and zebrafinch resolve to mm39 and taeGut2. Read the genome field in returned results if UCSC substitutes an assembly.\nExample: mouse",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "blat_type",
          "label": "BLAT sequence type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-st",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override automatic alphabet detection for this mapping.\nValue: Use DNA, protein, translated%20RNA or translated%20DNA exactly as the option expects.\nIf omitted: Gget infers DNA or protein from the submitted letters.\nConditions: The service uses at most the first 8,000 query characters. The reported start positions are incremented in the output table.\nExample: DNA",
          "taffish:cli": {
            "origin": "local",
            "short": "-st",
            "long": "--seqtype"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -seq/--sequence, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "sequence_file"
              },
              {
                "input": "assembly"
              },
              {
                "input": "blat_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-sequence_file",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sequence_file"
              }
            },
            "doc": "This input form needs a file.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matches",
            "label": "Locate a FASTA record on a UCSC assembly",
            "doc": "Read the assembly, strand, aligned span and chromosome coordinates. Gget adds one to the returned query and chromosome starts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequence_file"
              },
              {
                "input": "blat_type"
              },
              {
                "input": "assembly"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ],
            "common": [
              {
                "input": "sequence_file"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the assembly, strand, aligned span and chromosome coordinates. Gget adds one to the returned query and chromosome starts. Read mapping.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_file"
                    },
                    "value": {
                      "class": "File",
                      "location": "nucleotides.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "blat_type"
                    },
                    "value": "DNA"
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": "mouse"
                  },
                  {
                    "ref": {
                      "input": "csv"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "mapping.csv"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matches",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sequence_file"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/blat-file/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/blat-file/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
      "id": "#blat-literal",
      "class": "CommandLineTool",
      "label": "Locate a sequence string on a UCSC assembly",
      "doc": "Map a single sequence to a UCSC assembly with BLAT. A FASTA contributes its first record. The example exercises request construction and response parsing with a local test response. Live data require the named external service. Offline tests use invented responses to verify how this release processes the data.",
      "baseCommand": [
        "taf-gget",
        "gget",
        "blat"
      ],
      "inputs": [
        {
          "id": "sequence_text",
          "label": "Literal sequence query",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Supply one query sequence directly for a database alignment.\nValue: One unwrapped nucleotide or amino-acid sequence.\nIf omitted: This input form needs one sequence.\nConditions: Live service use transfers that sequence to the selected public endpoint. The checked fixture was processed offline.\nExample: Use the anonymous nucleotide string in the example."
        },
        {
          "id": "assembly",
          "label": "UCSC reference assembly",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select the UCSC genome against which to map the query.\nValue: A short assembly name or supported species alias.\nIf omitted: The CLI selects human, mapped to hg38.\nConditions: The aliases mouse and zebrafinch resolve to mm39 and taeGut2. Read the genome field in returned results if UCSC substitutes an assembly.\nExample: mouse",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "blat_type",
          "label": "BLAT sequence type",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-st",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Override automatic alphabet detection for this mapping.\nValue: Use DNA, protein, translated%20RNA or translated%20DNA exactly as the option expects.\nIf omitted: Gget infers DNA or protein from the submitted letters.\nConditions: The service uses at most the first 8,000 query characters. The reported start positions are incremented in the output table.\nExample: DNA",
          "taffish:cli": {
            "origin": "local",
            "short": "-st",
            "long": "--seqtype"
          }
        },
        {
          "id": "csv",
          "label": "CSV results",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-csv"
          },
          "doc": "Purpose: Select the module's CSV serialization for the result rows.\nValue: A switch taking no value.\nIf omitted: Use the module's default JSON representation.\nConditions: The option determines the actual format independently of the chosen filename. For DIAMOND the stdout version line precedes the data.\nExample: Enable when selecting a CSV result.",
          "taffish:cli": {
            "origin": "local",
            "short": "-csv",
            "long": "--csv"
          }
        },
        {
          "id": "out",
          "label": "Result filename",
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
          "doc": "Purpose: Write this query's result to the selected file.\nValue: A writable relative filename including any desired extension.\nIf omitted: Print the result to stdout when a result is found.\nConditions: Choose a filename for the selected format. A no-result or failing query may create no file.\nExample: report.json",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--out"
          }
        },
        {
          "id": "quiet",
          "label": "Reduce progress output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-q"
          },
          "doc": "Purpose: Suppress progress messages controlled by this gget module.\nValue: A switch taking no value.\nIf omitted: The module may write progress on stderr.\nConditions: Underlying executables and warnings can still write diagnostics. DIAMOND's version line remains on stdout.\nExample: Enable to reduce progress messages.",
          "taffish:cli": {
            "origin": "local",
            "short": "-q",
            "long": "--quiet"
          }
        }
      ],
      "stdout": ".gget.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file.",
          "outputBinding": {
            "glob": ".gget.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured diagnostics",
          "type": "File",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
          "outputBinding": {
            "glob": ".gget.stderr"
          }
        },
        {
          "id": "result_out",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Result filename",
          "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
          "outputBinding": {
            "glob": [
              "*.json",
              "*/*.json",
              "*.csv",
              "*/*.csv",
              "*.tsv",
              "*/*.tsv",
              "*.txt",
              "*/*.txt",
              "*.fa",
              "*/*.fa",
              "*.fasta",
              "*/*.fasta",
              "*.faa",
              "*/*.faa",
              "*.fna",
              "*/*.fna",
              "*.pdb",
              "*/*.pdb",
              "*.cif",
              "*/*.cif",
              "*.mmcif",
              "*/*.mmcif"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused. Named resources and positional values are supplied in the form."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Native options outside this form: -seq/--sequence, -j/--json."
        ],
        "missingOutputs": [
          "Use distinct, working-directory-relative result paths. External destinations and service-side data are outside the collected results."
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
          "evidence": "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py"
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
                "input": "sequence_text"
              },
              {
                "input": "assembly"
              },
              {
                "input": "blat_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              },
              {
                "input": "quiet"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "need-sequence_text",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "sequence_text"
              }
            },
            "doc": "This input form needs one sequence.",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "matches",
            "label": "Locate a sequence string on a UCSC assembly",
            "doc": "Read the assembly, strand, aligned span and chromosome coordinates. Gget adds one to the returned query and chromosome starts.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sequence_text"
              },
              {
                "input": "assembly"
              },
              {
                "input": "quiet"
              },
              {
                "input": "blat_type"
              },
              {
                "input": "csv"
              },
              {
                "input": "out"
              }
            ],
            "common": [
              {
                "input": "sequence_text"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the assembly, strand, aligned span and chromosome coordinates. Gget adds one to the returned query and chromosome starts. Inspect stdout and diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sequence_text"
                    },
                    "value": "AGCTACGTCGATCAAGTACGTCGATTCGGATAGCTCGATGACCT"
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": "human"
                  },
                  {
                    "ref": {
                      "input": "quiet"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-matches",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sequence_text"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
                  "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/blat-inline/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/service-01/blat-inline/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The table includes the genome, query bounds, chromosome bounds and strand. Read the result on stdout or in a named file.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check stderr for missing identifiers, rejected arguments, provider errors or missing results.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Result filename",
            "doc": "Write this query's result to the selected file. Choose a filename for the selected format. A no-result or failing query may create no file. CWL collects the named formats in the working directory or one child: json, csv, tsv, txt, fa, fasta, faa, fna, pdb, cif, mmcif.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/main.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/source/upstream/gget/gget_blat.py",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/module-help-01/blat/stdout",
              "../../../../../../logs/bio/tools/gget/0.30.8-r2/rev-1/installed-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "out"
              }
            },
            "output": "result_out"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "complete",
          "results": "partial",
          "basis": "The tasks collect both streams and the indicated local products. Service availability, file contents and arbitrary path locations are runtime conditions."
        }
      },
      "stderr": ".gget.stderr",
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
