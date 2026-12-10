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
  "taffish:entryBasis": "The released taf-das_tool launcher exposes DAS_Tool and the upstream Fasta_to_Contig2Bin.sh and Contigs2Bin_to_Fasta.sh scripts. This description covers these three programs, their help and version queries as applicable, and the launcher's help, version and compile preview. DIAMOND, BLASTP and Prodigal serve inside the scoring program. das-tool-smoke is packaging QA.",
  "taffish:app": {
    "repository": "https://github.com/taffish/das-tool",
    "name": "das_tool",
    "version": "1.1.7-r1",
    "command": "taf-das_tool"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a DAS Tool task",
      "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h.",
      "baseCommand": [
        "taf-das_tool",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Check captured stderr if the query fails.",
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
          "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/help/stdout"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#score",
            "#from-fastas",
            "#to-fastas",
            "#program-help",
            "#program-version",
            "#fasta-helper-help",
            "#table-helper-help",
            "#package-version",
            "#compile-preview"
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
            "label": "Choose a DAS Tool task",
            "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h. No data inputs or stdin are needed.",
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
                "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the installed package manual. Choose scoring to compare predictions for one assembly, FASTA to table to describe existing bins, or table to FASTA to extract sequences. For native options and software identity choose the matching query. The wrapper also accepts -h.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v.",
      "baseCommand": [
        "taf-das_tool",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Check captured stderr if the query fails.",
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
          "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/version/stdout"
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
            "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v. No data inputs or stdin are needed.",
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
                "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the package name, canonical repository and complete packaging version from stdout. The launcher also accepts -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "label": "Inspect the generated launcher",
      "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring.",
      "baseCommand": [
        "taf-das_tool",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Check captured stderr if the query fails.",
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
          "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr if the query fails."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This zero-input preview shows the default payload. To preview other arguments, append them on the command line after --compile."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/compile/stdout"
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
            "label": "Inspect the generated launcher",
            "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring. No data inputs or stdin are needed.",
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
                "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated shell for the default command. The launcher also accepts user-supplied arguments after --compile for a specific preview. The query performs no scoring.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "label": "Read the upstream scoring help",
      "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator.",
      "baseCommand": [
        "taf-das_tool",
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
          "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Check captured stderr if the query fails.",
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
          "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout"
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
            "label": "Read the upstream scoring help",
            "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator. No data inputs or stdin are needed.",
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
                "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Show usage, options and defaults for DAS_Tool 1.1.7. A bare launcher reaches the default program with no options and also displays native usage. -h is its short spelling after the wrapper separator.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#program-version",
      "class": "CommandLineTool",
      "label": "Identify the upstream program",
      "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v.",
      "baseCommand": [
        "taf-das_tool",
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
          "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Check captured stderr if the query fails.",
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
          "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Check captured stderr if the query fails."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-version/stdout"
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
            "label": "Identify the upstream program",
            "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v. No data inputs or stdin are needed.",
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
                "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print DAS Tool 1.1.7 on stdout. Use the package-version query to read the packaging revision. The upstream program also accepts -v.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Check captured stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-version/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#fasta-helper-help",
      "class": "CommandLineTool",
      "label": "Read FASTA-to-table help",
      "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
      "baseCommand": [
        "taf-das_tool",
        "Fasta_to_Contig2Bin.sh",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics.",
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
          "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The published helper printed its documented usage on stdout with exit 1."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout"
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
            "label": "Read FASTA-to-table help",
            "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed. No data inputs or stdin are needed.",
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
                "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the published helper's stdout. The old caption Fasta_to_Scaffolds2Bin is printed by Fasta_to_Contig2Bin.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#table-helper-help",
      "class": "CommandLineTool",
      "label": "Read table-to-FASTA help",
      "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
      "baseCommand": [
        "taf-das_tool",
        "Contigs2Bin_to_Fasta.sh",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics.",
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
          "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "The published helper printed its documented usage on stdout with exit 1."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout"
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
            "label": "Read table-to-FASTA help",
            "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed. No data inputs or stdin are needed.",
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
                "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed. No data inputs or stdin are needed.",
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
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the published helper's stdout. The old caption Scaffolds2Bin_to_Fasta is printed by Contigs2Bin_to_Fasta.sh. Both -h and --help display it and exit with status 1. A standard CWL runner consequently reports this text query as failed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The help text is written to stdout with exit 1. Read captured stderr for additional diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#score",
      "class": "CommandLineTool",
      "label": "Score and select bins",
      "doc": "Select nonredundant bins from predictions for the same uncompressed assembly. Each input table supplies contig ID and bin in two tab-separated columns. Use a fresh prefix. If you have only the assembly and tables, the program predicts proteins. With matching predicted proteins you can skip that step. Use matching marker caches to skip searches for the corresponding domains. Read the selected-bin summary and contig membership table together.",
      "baseCommand": [
        "taf-das_tool",
        "--"
      ],
      "inputs": [
        {
          "id": "tables",
          "label": "Contig-to-bin tables",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "itemSeparator": ","
          },
          "doc": "Purpose: Supply the competing predictions for the same assembly. Each table describes one binning method.\nValue: One or more headerless, tab-separated files. Column 1 is the contig ID and column 2 its bin. The paths are joined into a single comma-delimited word, in the order supplied.\nIf omitted: Scoring requires at least one table.\nConditions: IDs must occur in the assembly. Use simple filenames and paths without whitespace, commas or shell metacharacters. A comma always starts another path in this version.\nExample: Supply tiny.concoct.contigs2bin.tsv followed by tiny.metabat.contigs2bin.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--bins"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly FASTA",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-c",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the nucleotide sequences corresponding to the IDs in all input tables.\nValue: One nonempty, uncompressed FASTA file. Give unique contig identifiers before any description text in its headers.\nIf omitted: The scoring command requires an assembly.\nConditions: Duplicate IDs, compressed input and table IDs absent from the assembly stop processing. Read the run log for the reported IDs.\nExample: Use tiny.contigs.fa from the matching release example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-c",
            "long": "--contigs"
          }
        },
        {
          "id": "prefix",
          "label": "Output prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the set of result tables, log, and optional FASTA exports.\nValue: One output basename, optionally with a parent directory. This is a destination to create. Supply a simple path without whitespace or shell metacharacters.\nIf omitted: The scoring command requires an output prefix.\nConditions: The program tries to create missing parent directories. Use a writable, fresh prefix for each run to keep an earlier report from being mistaken for a new result.\nExample: Use results/run to write results/run_DASTool_summary.tsv and results/run_DASTool_contig2bin.tsv after successful selection.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--outputbasename"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "labels",
          "label": "Prediction labels",
          "type": [
            "null",
            {
              "type": "array",
              "items": "string"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-l",
            "itemSeparator": ","
          },
          "doc": "Purpose: Identify the input methods in the bin_set column.\nValue: One label per table in the same order, joined with literal commas. Choose distinct simple labels with no commas or whitespace.\nIf omitted: The program uses the table basenames. Duplicated label names receive numbered .binner. suffixes.\nConditions: If the label count differs, the program warns and uses the table basenames. Bin names occurring in different input sets are prefixed by the corresponding method.\nExample: For tables from CONCOCT and MetaBAT, supply concoct and metabat in that order.",
          "taffish:cli": {
            "origin": "local",
            "short": "-l",
            "long": "--labels"
          }
        },
        {
          "id": "proteins",
          "label": "Previously predicted proteins",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-p",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Score predictions using existing proteins and skip the gene-prediction step.\nValue: One Prodigal-style protein FASTA from this assembly. Its IDs end in an underscore and a gene number after the contig ID.\nIf omitted: DAS Tool predicts proteins from the assembly and writes PREFIX_proteins.faa.\nConditions: A new search writes marker and temporary files beside this FASTA. Supply a disposable copy in a writable directory. For a read-only input, use --resume with both matching marker sidecars already accessible.\nExample: Use tiny.proteins.faa from the same versioned example. Its bacterial cache is tiny.proteins.faa.bacteria.scg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-p",
            "long": "--proteins"
          },
          "secondaryFiles": [
            {
              "pattern": ".bacteria.scg",
              "required": false
            },
            {
              "pattern": ".archaea.scg",
              "required": false
            }
          ]
        },
        {
          "id": "engine",
          "label": "Marker search program",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "diamond",
                "blastp"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--search_engine"
          },
          "doc": "Purpose: Choose the search implementation used for marker identification.\nValue: diamond uses the bundled DIAMOND executable. blastp uses the BLAST+ search. These two values are available in the published image.\nIf omitted: The program uses diamond.\nConditions: Applies only when a marker search runs. The upstream help also names usearch. The separately licensed executable is absent from the image.\nExample: Select blastp when scoring a project copy of precomputed proteins with BLAST+.",
          "taffish:cli": {
            "origin": "local",
            "long": "--search_engine"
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
          "doc": "Purpose: Set the number of search workers. Multiple workers also split gene prediction when proteins are generated.\nValue: An integer count of threads. Choose a positive count within the job's CPU allocation.\nIf omitted: The program uses one worker.\nConditions: The implementation raises values below 1 to 1. Increasing threads changes resource use and intermediate files.\nExample: Set 2 for the packaged demonstration.",
          "taffish:cli": {
            "origin": "local",
            "short": "-t",
            "long": "--threads"
          }
        },
        {
          "id": "threshold",
          "label": "Bin selection threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--score_threshold"
          },
          "doc": "Purpose: Set the minimum bin score for inclusion in the selected result.\nValue: A numerical score. The help documents 0 to 1. This value is a score, not a percentage.\nIf omitted: DAS Tool uses 0.5.\nConditions: A bin exactly at the threshold can be selected. If no bin qualifies, the program exits 1 and writes a diagnostic to stdout and the run log. The example's small threshold is specific to the packaged test data.\nExample: Set 0.01 to reproduce the published tiny fixture. Interpret actual project scores in context.",
          "taffish:cli": {
            "origin": "local",
            "long": "--score_threshold"
          }
        },
        {
          "id": "duplicate",
          "label": "Penalty for duplicated markers",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--duplicate_penalty"
          },
          "doc": "Purpose: Weight the fraction of distinct marker names found more than once within a bin.\nValue: A numerical weight. The upstream help gives the range 0 to 3.\nIf omitted: The software uses 0.6.\nConditions: Affects scoring and bin selection when markers are duplicated. It does not filter rows from the input TSV.\nExample: Set 0.6 to reproduce the default weight explicitly.",
          "taffish:cli": {
            "origin": "local",
            "long": "--duplicate_penalty"
          }
        },
        {
          "id": "megabin",
          "label": "Penalty for extra marker copies",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--megabin_penalty"
          },
          "doc": "Purpose: Weight marker copies beyond one per distinct marker relative to the reference set size.\nValue: A numerical weight. The upstream help gives the range 0 to 3.\nIf omitted: The software uses 0.5.\nConditions: Changing this weight can change the selected bin set. It does not set a maximum bin size in bases.\nExample: Set 0.5 to reproduce the default weight explicitly.",
          "taffish:cli": {
            "origin": "local",
            "long": "--megabin_penalty"
          }
        },
        {
          "id": "iterations",
          "label": "Iterations after crossing the threshold",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--max_iter_post_threshold"
          },
          "doc": "Purpose: Limit the selection loop's additional iterations once the current candidate falls below the reporting threshold.\nValue: An integer iteration setting, usually nonnegative.\nIf omitted: The software uses 10.\nConditions: This controls the post-threshold loop. Bins reported as selected still have to meet the requested score threshold.\nExample: Use 10 to reproduce the published default setting.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_iter_post_threshold"
          }
        },
        {
          "id": "database",
          "label": "Marker database directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 12,
            "prefix": "--dbDirectory",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Locate a compatible preassembled marker database for both domains.\nValue: One directory containing bac.all.faa, arc.all.faa, bac.scg.faa, arc.scg.faa, bac.scg.lookup and arc.scg.lookup.\nIf omitted: The installed program uses its bundled db directory. No network access is needed for that database.\nConditions: If required files are missing, the program attempts extraction from a db.zip beside its installation and may stop. Mount a complete, readable directory when supplying this option.\nExample: Use a copy of the complete release database named marker-db.",
          "taffish:cli": {
            "origin": "local",
            "long": "--dbDirectory"
          }
        },
        {
          "id": "evaluations",
          "label": "Write input-bin evaluations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--write_bin_evals"
          },
          "doc": "Purpose: Save the initial scored input bins before selection to PREFIX_allBins.eval.\nValue: A switch with no attached value.\nIf omitted: The per-input evaluation file is skipped.\nConditions: Its rows describe input bins with marker evidence. The selected-bin summary is a separate file.\nExample: Enable --write_bin_evals.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_bin_evals"
          }
        },
        {
          "id": "export_bins",
          "label": "Export bin FASTA files",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--write_bins"
          },
          "doc": "Purpose: Create PREFIX_DASTool_bins with one .fa per output bin.\nValue: A switch with no attached value.\nIf omitted: FASTA files are skipped. The selected membership table remains the source for assignments.\nConditions: An unbinned entry can also produce unbinned.fa when --write_unbinned is set.\nExample: Enable --write_bins.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_bins"
          }
        },
        {
          "id": "unbinned",
          "label": "Record remaining unselected contigs",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--write_unbinned"
          },
          "doc": "Purpose: Include remaining participating contigs under the label unbinned in the result mapping.\nValue: A switch with no attached value.\nIf omitted: The selected mapping omits unselected contigs.\nConditions: This operates on input bin assignments. Check distinct contig IDs when counting rows and compare with the original assembly for records absent from every input table.\nExample: Enable --write_unbinned.",
          "taffish:cli": {
            "origin": "local",
            "long": "--write_unbinned"
          }
        },
        {
          "id": "resume",
          "label": "Reuse marker assignments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--resume"
          },
          "doc": "Purpose: Look beside the current proteins for the bacterial and archaeal .scg files and reuse each existing one.\nValue: A switch with no attached value.\nIf omitted: The program searches for markers again, even when previous files exist.\nConditions: Cache lookup is by filename. Confirm that both files correspond to these exact proteins, assembly and database. A missing domain cache triggers a search. An existing empty cache gives a warning for that domain.\nExample: Enable --resume.",
          "taffish:cli": {
            "origin": "local",
            "long": "--resume"
          }
        },
        {
          "id": "debug",
          "label": "Retain detailed diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--debug"
          },
          "doc": "Purpose: Include intermediate tables, search diagnostics and additional information in the run log.\nValue: A switch with no attached value.\nIf omitted: The run still writes its ordinary log.\nConditions: Diagnostic and intermediate files can be large. Check the process log and both streams if a run stops.\nExample: Enable --debug.",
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
          "doc": "Progress and some native errors appear on stdout. Read the selected-bin summary and membership table in the output prefix.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Inspect captured stderr and the run log alongside stdout when the command stops. Incomplete runs can leave a log, a length table or intermediate files.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "summary",
          "label": "Selected-bin summary",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "One row per selected bin. Inspect bin, bin_set, N50, unique_SCGs, SCG_completeness, SCG_redundancy and bin_score.",
          "outputBinding": {
            "glob": [
              "*_DASTool_summary.tsv",
              "*/*_DASTool_summary.tsv"
            ]
          }
        },
        {
          "id": "membership",
          "label": "Selected contig assignments",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Headerless contig ID and bin name. With --write_unbinned, count rows labelled unbinned separately when computing selected membership. In the shipped complete test at threshold 1, the summary has 2 selected bins and the mapping has 28 selected contigs plus 20 unbinned contigs.",
          "outputBinding": {
            "glob": [
              "*_DASTool_contig2bin.tsv",
              "*/*_DASTool_contig2bin.tsv"
            ]
          }
        },
        {
          "id": "log",
          "label": "Program log",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read parameters, progress, diagnostics and optional debug tables. A log alone does not establish successful selection.",
          "outputBinding": {
            "glob": [
              "*_DASTool.log",
              "*/*_DASTool.log"
            ]
          }
        },
        {
          "id": "lengths",
          "label": "Contig lengths",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Contig ID and assembly sequence length in bases, computed before scoring.",
          "outputBinding": {
            "glob": [
              "*.seqlength",
              "*/*.seqlength"
            ]
          }
        },
        {
          "id": "evaluated",
          "label": "Input-bin evaluations",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Before selection, the initial scores for input bins with marker evidence. One bin may compete with others for the same contigs.",
          "outputBinding": {
            "glob": [
              "*_allBins.eval",
              "*/*_allBins.eval"
            ]
          }
        },
        {
          "id": "fastas",
          "label": "Exported bin directory",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "doc": "One .fa file per exported bin. Compare headers with the membership table. An unbinned.fa can also appear.",
          "outputBinding": {
            "glob": [
              "*_DASTool_bins",
              "*/*_DASTool_bins"
            ]
          }
        },
        {
          "id": "predicted",
          "label": "Predicted proteins",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Protein predictions derived from the assembly using the same output prefix.",
          "outputBinding": {
            "glob": [
              "*_proteins.faa",
              "*/*_proteins.faa"
            ]
          }
        },
        {
          "id": "markers",
          "label": "Marker cache files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Marker assignments sit beside the actual protein file. Either domain can have no assignments. A supplied protein can put these files outside the CWL output directory.",
          "outputBinding": {
            "glob": [
              "*.bacteria.scg",
              "*/*.bacteria.scg",
              "*.archaea.scg",
              "*/*.archaea.scg"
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
          "doc": "Progress and some native errors appear on stdout. Read the selected-bin summary and membership table in the output prefix."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect captured stderr and the run log alongside stdout when the command stops. Incomplete runs can leave a log, a length table or intermediate files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "File ports collect matching names in the job root and one immediate subdirectory. Fetch deeper or externally located results from the chosen prefix. Search scratch files and domain caches beside an externally supplied protein FASTA can remain outside the CWL outputs."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json"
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
                "input": "tables"
              },
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "proteins"
              },
              {
                "input": "engine"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "megabin"
              },
              {
                "input": "iterations"
              },
              {
                "input": "database"
              },
              {
                "input": "evaluations"
              },
              {
                "input": "export_bins"
              },
              {
                "input": "unbinned"
              },
              {
                "input": "resume"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "score-inputs",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "tables"
                  }
                },
                {
                  "op": "count",
                  "ref": {
                    "input": "tables"
                  },
                  "min": 1
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "assembly"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "prefix"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "prefix"
                  },
                  "value": ""
                }
              ]
            },
            "doc": "Provide at least one membership table, a matching assembly and a nonempty output prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "label-count",
            "severity": "warning",
            "assert": {
              "op": "sameLength",
              "refs": [
                {
                  "input": "labels"
                },
                {
                  "input": "tables"
                }
              ]
            },
            "doc": "DAS Tool warns and uses table basenames when lengths differ.",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
            "key": "predict",
            "label": "Start from an assembly and binning tables",
            "doc": "Use one or more tables from the same assembly. Give the FASTA and a fresh writable output prefix. With no protein file, the program predicts proteins and searches the bundled marker database. Read PREFIX_DASTool_summary.tsv for selected bins and PREFIX_DASTool_contig2bin.tsv for their contigs.",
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
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "proteins"
              },
              {
                "input": "engine"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "megabin"
              },
              {
                "input": "iterations"
              },
              {
                "input": "database"
              },
              {
                "input": "evaluations"
              },
              {
                "input": "export_bins"
              },
              {
                "input": "unbinned"
              },
              {
                "input": "resume"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "tables"
              },
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use one or more tables from the same assembly. Give the FASTA and a fresh writable output prefix. With no protein file, the program predicts proteins and searches the bundled marker database. Read PREFIX_DASTool_summary.tsv for selected bins and PREFIX_DASTool_contig2bin.tsv for their contigs.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "run"
                  }
                ]
              },
              {
                "key": "export",
                "doc": "For the release test fixture request evaluations, per-bin FASTAs, unbinned assignments and debug details.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "concoct",
                      "maxbin2",
                      "metabat",
                      "tetraESOM"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "export_bins"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "evaluations"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "unbinned"
                    },
                    "value": true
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
                "key": "select-predict",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "proteins"
                        }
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
                              "input": "resume"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "resume"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "membership",
              "log",
              "lengths",
              "evaluated",
              "fastas",
              "predicted",
              "markers",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "provided",
            "label": "Score an existing protein prediction",
            "doc": "Supply the matching Prodigal-format protein FASTA from this assembly in a writable private staging directory. This skips gene prediction and runs the selected marker search. The supplied protein file determines the location of the search results. Read the selected summary and membership table under the specified prefix.",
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
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "proteins"
              },
              {
                "input": "engine"
              },
              {
                "input": "evaluations"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "megabin"
              },
              {
                "input": "iterations"
              },
              {
                "input": "database"
              },
              {
                "input": "export_bins"
              },
              {
                "input": "unbinned"
              },
              {
                "input": "resume"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "tables"
              },
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "proteins"
              },
              {
                "input": "engine"
              },
              {
                "input": "evaluations"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the matching Prodigal-format protein FASTA from this assembly in a writable private staging directory. This skips gene prediction and runs the selected marker search. The supplied protein file determines the location of the search results. Read the selected summary and membership table under the specified prefix.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "concoct",
                      "maxbin2",
                      "metabat",
                      "tetraESOM"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "fresh/tiny.proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "engine"
                    },
                    "value": "blastp"
                  },
                  {
                    "ref": {
                      "input": "evaluations"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-provided",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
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
                              "input": "resume"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "resume"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "membership",
              "log",
              "lengths",
              "evaluated",
              "fastas",
              "predicted",
              "markers",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "cached",
            "label": "Reuse the marker files for matching proteins",
            "doc": "Place both matching .bacteria.scg and .archaea.scg beside the protein FASTA and select --resume. Confirm their provenance. The selection runs again under the new prefix. Read the log to see which domain searches were skipped and inspect the new summary and membership table.",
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
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "proteins"
              },
              {
                "input": "resume"
              },
              {
                "input": "engine"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "megabin"
              },
              {
                "input": "iterations"
              },
              {
                "input": "database"
              },
              {
                "input": "evaluations"
              },
              {
                "input": "export_bins"
              },
              {
                "input": "unbinned"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "tables"
              },
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "proteins"
              },
              {
                "input": "resume"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Place both matching .bacteria.scg and .archaea.scg beside the protein FASTA and select --resume. Confirm their provenance. The selection runs again under the new prefix. Read the log to see which domain searches were skipped and inspect the new summary and membership table.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "concoct",
                      "maxbin2",
                      "metabat",
                      "tetraESOM"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "cached/tiny.proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "database",
                "doc": "Use a complete local copy of the shipped database and explicit scoring weights with the same cached input.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "run"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "concoct",
                      "maxbin2",
                      "metabat",
                      "tetraESOM"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "proteins"
                    },
                    "value": {
                      "class": "File",
                      "location": "cached/tiny.proteins.faa"
                    }
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "database"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "marker-db"
                    }
                  },
                  {
                    "ref": {
                      "input": "duplicate"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "megabin"
                    },
                    "value": 0.5
                  },
                  {
                    "ref": {
                      "input": "iterations"
                    },
                    "value": 10
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cached",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "proteins"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "membership",
              "log",
              "lengths",
              "evaluated",
              "fastas",
              "predicted",
              "markers",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "previous-prefix",
            "label": "Reuse marker files kept beside an earlier output prefix",
            "doc": "Start with the same assembly and prediction settings. Prepare cached-run/run_proteins.faa.bacteria.scg and cached-run/run_proteins.faa.archaea.scg from the matching prior run under the writable job directory. Supply that prefix and enable --resume. Without -p the proteins are predicted again. The log identifies which marker files were reused. Earlier results of the same name can be overwritten.",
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
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "resume"
              },
              {
                "input": "proteins"
              },
              {
                "input": "engine"
              },
              {
                "input": "duplicate"
              },
              {
                "input": "megabin"
              },
              {
                "input": "iterations"
              },
              {
                "input": "database"
              },
              {
                "input": "evaluations"
              },
              {
                "input": "export_bins"
              },
              {
                "input": "unbinned"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "tables"
              },
              {
                "input": "assembly"
              },
              {
                "input": "prefix"
              },
              {
                "input": "labels"
              },
              {
                "input": "threads"
              },
              {
                "input": "threshold"
              },
              {
                "input": "resume"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start with the same assembly and prediction settings. Prepare cached-run/run_proteins.faa.bacteria.scg and cached-run/run_proteins.faa.archaea.scg from the matching prior run under the writable job directory. Supply that prefix and enable --resume. Without -p the proteins are predicted again. The log identifies which marker files were reused. Earlier results of the same name can be overwritten.",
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
                        "location": "tiny.concoct.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.maxbin2.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.metabat.contigs2bin.tsv"
                      },
                      {
                        "class": "File",
                        "location": "tiny.tetraESOM.contigs2bin.tsv"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "tiny.contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "prefix"
                    },
                    "value": "cached-run/run"
                  },
                  {
                    "ref": {
                      "input": "labels"
                    },
                    "value": [
                      "concoct",
                      "maxbin2",
                      "metabat",
                      "tetraESOM"
                    ]
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "threshold"
                    },
                    "value": 0.01
                  },
                  {
                    "ref": {
                      "input": "resume"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-previous-prefix",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "proteins"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "resume"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "membership",
              "log",
              "lengths",
              "evaluated",
              "fastas",
              "predicted",
              "markers",
              "scratch"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Progress and some native errors appear on stdout. Read the selected-bin summary and membership table in the output prefix.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect captured stderr and the run log alongside stdout when the command stops. Incomplete runs can leave a log, a length table or intermediate files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "summary",
            "label": "Selected-bin summary",
            "doc": "One row per selected bin. Inspect bin, bin_set, N50, unique_SCGs, SCG_completeness, SCG_redundancy and bin_score.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "membership",
            "label": "Selected contig assignments",
            "doc": "Headerless contig ID and bin name. With --write_unbinned, count rows labelled unbinned separately when computing selected membership. In the shipped complete test at threshold 1, the summary has 2 selected bins and the mapping has 28 selected contigs plus 20 unbinned contigs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "log",
            "label": "Program log",
            "doc": "Read parameters, progress, diagnostics and optional debug tables. A log alone does not establish successful selection.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "lengths",
            "label": "Contig lengths",
            "doc": "Contig ID and assembly sequence length in bases, computed before scoring.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "evaluated",
            "label": "Input-bin evaluations",
            "doc": "Before selection, the initial scores for input bins with marker evidence. One bin may compete with others for the same contigs.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "evaluations"
              },
              "value": true
            }
          },
          {
            "key": "fastas",
            "label": "Exported bin directory",
            "doc": "One .fa file per exported bin. Compare headers with the membership table. An unbinned.fa can also appear.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "export_bins"
              },
              "value": true
            }
          },
          {
            "key": "predicted",
            "label": "Predicted proteins",
            "doc": "Protein predictions derived from the assembly using the same output prefix.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "defined",
                "ref": {
                  "input": "proteins"
                }
              }
            }
          },
          {
            "key": "markers",
            "label": "Marker cache files",
            "doc": "Marker assignments sit beside the actual protein file. Either domain can have no assignments. A supplied protein can put these files outside the CWL output directory.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "scratch",
            "label": "Protein-side scratch and search files",
            "doc": "Searches can create several intermediate files beside the proteins. Keep a writable private copy for a new search. Inspect the log for the chosen paths.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/upstream-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/DAS_Tool.R",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/scores-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/unbinned-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/input-diagnostics-02/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#from-fastas",
      "class": "CommandLineTool",
      "label": "Make a membership table from bin FASTAs",
      "doc": "Read matching files from one directory and write a two-column mapping to stdout. Save that stream as a TSV for scoring or extraction.",
      "baseCommand": [
        "taf-das_tool",
        "Fasta_to_Contig2Bin.sh"
      ],
      "inputs": [
        {
          "id": "directory",
          "label": "Directory of bin FASTAs",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the FASTA files for the input bins from one directory.\nValue: One directory with one FASTA per bin. Matching filenames determine bin names. Supply simple names and short, unique sequence IDs.\nIf omitted: The helper scans the process working directory.\nConditions: The helper writes a header's text to column 1, including any description. Use headers containing only IDs for a clean two-column mapping. Ensure at least one filename matches the extension.\nExample: Use the bins directory containing lake.fasta and moss.fasta.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--input_folder"
          }
        },
        {
          "id": "extension",
          "label": "Filename extension",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-e",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Select which FASTA files belong to this conversion.\nValue: One filename extension without the leading dot.\nIf omitted: Only files ending in .fasta are read.\nConditions: Nonmatching files are skipped. The helper scans just the selected directory.\nExample: Use fna to read extra.fna in the same example directory.",
          "taffish:cli": {
            "origin": "local",
            "short": "-e",
            "long": "--extension"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Capture the headerless contig ID and bin name on standard output. There is one row for each matching FASTA header.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Inspect stderr for missing directories or unmatched extensions and check that the captured table has the expected rows.",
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
          "doc": "Capture the headerless contig ID and bin name on standard output. There is one row for each matching FASTA header."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for missing directories or unmatched extensions and check that the captured table has the expected rows."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json"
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
                "input": "extension"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "directory",
            "label": "Convert FASTAs in a named directory",
            "doc": "Choose the directory of bins. The filename without its extension supplies the bin name. The TSV is written to captured stdout.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "extension"
              }
            ],
            "common": [
              {
                "input": "directory"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose the directory of bins. The filename without its extension supplies the bin name. The TSV is written to captured stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  }
                ]
              },
              {
                "key": "extension",
                "doc": "Select only .fna files in the same directory.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "directory"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "bins"
                    }
                  },
                  {
                    "ref": {
                      "input": "extension"
                    },
                    "value": "fna"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-directory",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "directory"
                  }
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "current",
            "label": "Convert bin FASTAs in the working directory",
            "doc": "Run in a working directory already populated with bin FASTAs. Leaving the directory field empty scans the current directory. Capture stdout and check the assignments.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "directory"
              },
              {
                "input": "extension"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run in a working directory already populated with bin FASTAs. Leaving the directory field empty scans the current directory. Capture stdout and check the assignments.",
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
                "key": "select-current",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "directory"
                    }
                  }
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Capture the headerless contig ID and bin name on standard output. There is one row for each matching FASTA header.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for missing directories or unmatched extensions and check that the captured table has the expected rows.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/fasta-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Fasta_to_Contig2Bin.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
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
      "id": "#to-fastas",
      "class": "CommandLineTool",
      "label": "Extract bin FASTAs from a membership table",
      "doc": "Provide a headerless contig-to-bin table and its assembly. Name a fresh writable output folder. Each resulting bin FASTA contains the original sequences selected by contig ID.",
      "baseCommand": [
        "taf-das_tool",
        "Contigs2Bin_to_Fasta.sh"
      ],
      "inputs": [
        {
          "id": "table",
          "label": "Membership table",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-i",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the contig ID and bin name for each sequence to extract.\nValue: A two-column, headerless table, tab-separated by default. Use simple bin names and one row per intended contig assignment.\nIf omitted: A meaningful extraction requires the table.\nConditions: IDs must match assembly headers. The script does not independently prove every requested ID was recovered.\nExample: Use assignments.tsv from the two-bin conversion example.",
          "taffish:cli": {
            "origin": "local",
            "short": "-i",
            "long": "--scaffolds2bin"
          }
        },
        {
          "id": "assembly",
          "label": "Assembly for extraction",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-a",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the contig sequences that will be placed in bin FASTA files.\nValue: One readable assembly FASTA with the IDs used in the table.\nIf omitted: A meaningful extraction requires the assembly.\nConditions: Only assigned contigs are requested from the assembly. Compare identifiers and bases to verify a conversion.\nExample: Use contigs.fa, which includes one extra sequence outside assignments.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-a",
            "long": "--assembly"
          }
        },
        {
          "id": "folder",
          "label": "Destination directory",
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
          "doc": "Purpose: Choose a writable directory for the extracted bin FASTAs.\nValue: A new directory name or simple path under an existing parent.\nIf omitted: The helper appends _fasta to the input table path. A table in a read-only stage will need an explicit writable output folder.\nConditions: Prefer a fresh directory. The helper clears existing .ctgtmp scratch files there and can overwrite bin FASTAs of the same name.\nExample: Use restored to write restored/lake.fasta and restored/moss.fasta.",
          "taffish:cli": {
            "origin": "local",
            "short": "-o",
            "long": "--output_folder"
          },
          "taffish:role": "output-path"
        },
        {
          "id": "delimiter",
          "label": "Alternate table separator",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Interpret another separator between a contig ID and its bin name.\nValue: A separator used in a Perl substitution. A comma is suitable for a simple unquoted two-column file.\nIf omitted: The helper reads tab-delimited input.\nConditions: The conversion does not parse quoted CSV. When a different separator is given, the normalized table is kept as scaffolds2bin.tsv in the output directory.\nExample: Use a comma for assignments.csv containing lake_01,lake on its first line.",
          "taffish:cli": {
            "origin": "local",
            "short": "-d",
            "long": "--delimiter"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The helper identifies the extraction directory on stdout. Read the .fasta files in that directory for sequences.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Inspect stderr for path or retrieval problems, then compare the output headers with the assignments.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "restored",
          "label": "Extracted bin FASTAs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Read each bin's FASTA under the destination directory, up to two levels below the job root.",
          "outputBinding": {
            "glob": [
              "*.fasta",
              "*/*.fasta",
              "*/*/*.fasta"
            ]
          }
        },
        {
          "id": "normalized",
          "label": "Converted membership table",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "When the alternate separator is used, read the normalized tab-separated mapping.",
          "outputBinding": {
            "glob": [
              "scaffolds2bin.tsv",
              "*/scaffolds2bin.tsv",
              "*/*/scaffolds2bin.tsv"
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
          "doc": "The helper identifies the extraction directory on stdout. Read the .fasta files in that directory for sequences."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr for path or retrieval problems, then compare the output headers with the assignments."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "A destination outside the job directory or more than two levels deep needs separate retrieval. With -o omitted, the actual folder lies beside the input table and requires permission to create it."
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
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-11-30",
          "scope": [
            "Compared the released invocation with its retained stdout and the expected result files where applicable."
          ],
          "evidence": "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json"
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
                "input": "table"
              },
              {
                "input": "assembly"
              },
              {
                "input": "folder"
              },
              {
                "input": "delimiter"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "extract",
            "label": "Extract bins from a tab-separated table",
            "doc": "Give the matching assembly and TSV. Choose a fresh output directory to collect one FASTA per bin. The minimal portable example directs files into restored.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "table"
              },
              {
                "input": "assembly"
              },
              {
                "input": "folder"
              },
              {
                "input": "delimiter"
              }
            ],
            "common": [
              {
                "input": "table"
              },
              {
                "input": "assembly"
              },
              {
                "input": "folder"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the matching assembly and TSV. Choose a fresh output directory to collect one FASTA per bin. The minimal portable example directs files into restored.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "assignments.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "restored"
                  }
                ]
              },
              {
                "key": "beside-table",
                "doc": "Using a disposable table in a writable directory, leave the folder unset and inspect assignments.tsv_fasta beside the table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "writable/assignments.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-extract",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "delimiter"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "delimiter"
                      },
                      "value": "\\t"
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "separated",
            "label": "Extract bins from a simple comma-separated mapping",
            "doc": "Select the actual separator and give the matching assembly. Check the retained scaffolds2bin.tsv and the bin FASTAs under the output folder. This example has two plain columns with no quoted commas.",
            "kind": "generation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "table"
              },
              {
                "input": "assembly"
              },
              {
                "input": "folder"
              },
              {
                "input": "delimiter"
              }
            ],
            "common": [
              {
                "input": "table"
              },
              {
                "input": "assembly"
              },
              {
                "input": "folder"
              },
              {
                "input": "delimiter"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select the actual separator and give the matching assembly. Check the retained scaffolds2bin.tsv and the bin FASTAs under the output folder. This example has two plain columns with no quoted commas.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": {
                      "class": "File",
                      "location": "assignments.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "assembly"
                    },
                    "value": {
                      "class": "File",
                      "location": "contigs.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "folder"
                    },
                    "value": "comma_bins"
                  },
                  {
                    "ref": {
                      "input": "delimiter"
                    },
                    "value": ","
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-separated",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "delimiter"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "delimiter"
                      },
                      "value": "\\t"
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "delimiter"
                      },
                      "value": ""
                    }
                  ]
                },
                "doc": "Use the input combination described for this task. Optional controls retain their native omission behavior.",
                "evidence": [
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
                  "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "files",
              "converted"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The helper identifies the extraction directory on stdout. Read the .fasta files in that directory for sequences.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr for path or retrieval problems, then compare the output headers with the assignments.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "files",
            "label": "One FASTA per bin",
            "doc": "Files named BIN.fasta in the selected folder. Read the IDs and sequences to verify the assignments.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "converted",
            "label": "Normalized membership table",
            "doc": "The alternate-separator path saves scaffolds2bin.tsv in the destination folder.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/table-helper-help/stdout",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/image-02/installed/opt/das_tool/src/Contigs2Bin_to_Fasta.sh",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/conversions-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/helper-modes-01/result.json",
              "../../../../../../logs/bio/tools/das_tool/1.1.7-r1/rev-1/source/package/docs/help.md"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "delimiter"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "delimiter"
                  },
                  "value": "\\t"
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "delimiter"
                  },
                  "value": ""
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
