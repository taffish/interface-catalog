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
  "taffish:entryBasis": "The official wheel installs dRep, parse_stb.py and ScaffoldLevel_dRep.py. The TAFFISH release also includes a package self-check. This description covers their public tasks and host queries. Comparison and quality dependencies have their own interfaces.",
  "taffish:app": {
    "repository": "https://github.com/taffish/drep",
    "name": "drep",
    "version": "4.0.3-r1",
    "command": "taf-drep"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a dRep task",
      "doc": "Read the package guide with --help or -h. Use dRep compare for membership and pairwise comparisons, dereplicate to choose representatives, and check_dependencies to inspect the runtime. The upstream helpers convert scaffold mappings and compare scaffold sets. The retained scaffold comparator miscounts lengths. Use its help and the package check to inspect the defect.",
      "baseCommand": [
        "taf-drep",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Tagged host wrapper displayed its package help."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
          "date": "2026-12-02"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-default",
            "#drep-help",
            "#compare-help",
            "#dereplicate-help",
            "#dependencies-help",
            "#stb-help",
            "#scaffold-help",
            "#scaffold-version",
            "#package-check-help",
            "#dependencies",
            "#compare",
            "#dereplicate",
            "#stb-map",
            "#stb-split",
            "#scaffold",
            "#package-check"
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
            "label": "Choose a dRep task",
            "doc": "Read the package guide with --help or -h. Use dRep compare for membership and pairwise comparisons, dereplicate to choose representatives, and check_dependencies to inspect the runtime. The upstream helpers convert scaffold mappings and compare scaffold sets. The retained scaffold comparator miscounts lengths. Use its help and the package check to inspect the defect.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package guide with --help or -h. Use dRep compare for membership and pairwise comparisons, dereplicate to choose representatives, and check_dependencies to inspect the runtime. The upstream helpers convert scaffold mappings and compare scaffold sets. The retained scaffold comparator miscounts lengths. Use its help and the package check to inspect the defect.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
      "label": "Identify the wrapping release",
      "doc": "Print the package, exact wrapping version and source repository with --version or -v.",
      "baseCommand": [
        "taf-drep",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Tagged host wrapper displayed the wrapping version."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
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
            "label": "Identify the wrapping release",
            "doc": "Print the package, exact wrapping version and source repository with --version or -v.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the package, exact wrapping version and source repository with --version or -v.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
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
      "label": "Inspect the default launch command",
      "doc": "Print the shell expansion for the default dRep command. The host also accepts --compile before a named command and its arguments.",
      "baseCommand": [
        "taf-drep",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/src/main.taf"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Tagged host wrapper compiled the default command with Docker and Podman."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json",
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
            "label": "Inspect the default launch command",
            "doc": "Print the shell expansion for the default dRep command. The host also accepts --compile before a named command and its arguments.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the shell expansion for the default dRep command. The host also accepts --compile before a named command and its arguments.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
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
      "id": "#drep-help",
      "class": "CommandLineTool",
      "label": "List dRep operations",
      "doc": "Read the upstream operation list. An empty upstream argument list, -h and --help print the same navigation. The wrapper also reaches this help with taf-drep -- --help.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/drep-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "List dRep operations",
            "doc": "Read the upstream operation list. An empty upstream argument list, -h and --help print the same navigation. The wrapper also reaches this help with taf-drep -- --help.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the upstream operation list. An empty upstream argument list, -h and --help print the same navigation. The wrapper also reaches this help with taf-drep -- --help.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/drep-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/drep-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/drep-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/host-01/result.json"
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
      "id": "#compare-help",
      "class": "CommandLineTool",
      "label": "Read compare options",
      "doc": "Print the comparison parser's options without opening a dRep work directory.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "compare",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read compare options",
            "doc": "Print the comparison parser's options without opening a dRep work directory.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the comparison parser's options without opening a dRep work directory.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#dereplicate-help",
      "class": "CommandLineTool",
      "label": "Read dereplication options",
      "doc": "Print filtering, clustering and scoring options without running the workflow.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "dereplicate",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read dereplication options",
            "doc": "Print filtering, clustering and scoring options without running the workflow.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print filtering, clustering and scoring options without running the workflow.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#dependencies-help",
      "class": "CommandLineTool",
      "label": "Read dependency-check help",
      "doc": "Print the options of the dependency checker. This query does not inspect the installed programs.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "check_dependencies",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read dependency-check help",
            "doc": "Print the options of the dependency checker. This query does not inspect the installed programs.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the options of the dependency checker. This query does not inspect the installed programs.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#stb-help",
      "class": "CommandLineTool",
      "label": "Read mapping-helper help",
      "doc": "Read the usage and options for generating a scaffold-to-bin table and extracting bin FASTAs.",
      "baseCommand": [
        "taf-drep",
        "parse_stb.py",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read mapping-helper help",
            "doc": "Read the usage and options for generating a scaffold-to-bin table and extracting bin FASTAs.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the usage and options for generating a scaffold-to-bin table and extracting bin FASTAs.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#scaffold-help",
      "class": "CommandLineTool",
      "label": "Read scaffold-helper help",
      "doc": "Read the ordered-input and self-comparison usage of the upstream auxiliary program.",
      "baseCommand": [
        "taf-drep",
        "ScaffoldLevel_dRep.py",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read scaffold-helper help",
            "doc": "Read the ordered-input and self-comparison usage of the upstream auxiliary program.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the ordered-input and self-comparison usage of the upstream auxiliary program.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#scaffold-version",
      "class": "CommandLineTool",
      "label": "Read the scaffold-helper version",
      "doc": "Print the helper name and dRep's packaged software version.",
      "baseCommand": [
        "taf-drep",
        "ScaffoldLevel_dRep.py",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read the scaffold-helper version",
            "doc": "Print the helper name and dRep's packaged software version.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the helper name and dRep's packaged software version.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-version/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-version/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-version/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#package-check-help",
      "class": "CommandLineTool",
      "label": "Read the package check modes",
      "doc": "Print the modes of the package-owned diagnostic without launching a comparison.",
      "baseCommand": [
        "taf-drep",
        "drep-smoke",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Read the package check modes",
            "doc": "Print the modes of the package-owned diagnostic without launching a comparison.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the modes of the package-owned diagnostic without launching a comparison.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#dependencies",
      "class": "CommandLineTool",
      "label": "Inspect the installed comparison tools",
      "doc": "Read the status and location on each output row. The command can exit successfully with missing optional tools. The tested image reports skani, Mash, nucmer, fastANI and Prodigal present. CheckM, ANIcalculator, NSimScan and Centrifuge are absent.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "check_dependencies"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the text from capture.stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the text from capture.stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read the output of the named query in the fixed ARM64 image."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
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
            "label": "Inspect the installed comparison tools",
            "doc": "Read the status and location on each output row. The command can exit successfully with missing optional tools. The tested image reports skani, Mash, nucmer, fastANI and Prodigal present. CheckM, ANIcalculator, NSimScan and Centrifuge are absent.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No data files or input stream needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the status and location on each output row. The command can exit successfully with missing optional tools. The tested image reports skani, Mash, nucmer, fastANI and Prodigal present. CheckM, ANIcalculator, NSimScan and Centrifuge are absent.",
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
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the text from capture.stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dependencies/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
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
      "id": "#compare",
      "class": "CommandLineTool",
      "label": "Compare and cluster assemblies",
      "doc": "Create membership and comparison tables in a named work directory. The work directory is reusable by the native CLI if the stored assembly paths are still accessible.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "compare"
      ],
      "inputs": [
        {
          "id": "work_directory",
          "label": "dRep working directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create a work directory or resume a previous dRep run in a writable copy.\nValue: A directory path. Use a fresh relative name for a new CWL job.\nIf omitted: A work directory is required for this command.\nConditions: For reuse, preserve data_tables/Bdb.csv and read access to the original FASTAs at its recorded locations. Existing tables, clusters and plots can be overwritten. A fresh CWL work directory has no previous dRep state unless the caller supplies it.\nExample: comparison stores the tables and figures for a new comparison."
        },
        {
          "id": "processors",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--processors"
          },
          "doc": "Purpose: Set the worker count for comparison processes that support parallelism.\nValue: A positive integer thread count.\nIf omitted: The command requests 6 workers.\nConditions: Available CPU, memory and the selected comparison implementation bound useful parallelism.\nExample: 1 uses one worker on the two-file fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--processors",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The command requests 6 workers."
          }
        },
        {
          "id": "debug",
          "label": "Debug output and cache reuse",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--debug"
          },
          "doc": "Purpose: Record extra diagnostic output and allow the cluster controller to reuse intermediate tables.\nValue: Enable the switch without a value.\nIf omitted: Use normal logging and recompute cluster stages without the debug table-reuse shortcut.\nConditions: Debug mode may reload existing primary and secondary tables. Verify the original inputs and parameters and inspect log/logger.log when resuming.\nExample: Enable on a fresh comparison to retain detailed command logs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "Use normal logging and recompute cluster stages without the debug table-reuse shortcut."
          }
        },
        {
          "id": "genomes",
          "label": "Assembly files or path list",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--genomes",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Identify the assemblies to register in the work directory.\nValue: One FASTA per array item, or exactly one text file listing one accessible assembly path per line. Keep FASTA basenames unique.\nIf omitted: dRep reads the existing data_tables/Bdb.csv. An empty new work directory has no genome inventory.\nConditions: Provide new inputs only when the target has no Bdb. A manifest supplies paths as seen by the running process. Staging the manifest alone does not stage its referenced assemblies.\nExample: Supply [a.fa, b.fa] directly, or [genomes.list] when every listed path is accessible.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomes",
            "short": "-g"
          }
        },
        {
          "id": "S_algorithm",
          "label": "Secondary comparison algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "ANImf",
                "ANIn",
                "fastANI",
                "gANI",
                "goANI",
                "skani"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--S_algorithm"
          },
          "doc": "Purpose: Choose the measurement used to compare assemblies within each primary cluster.\nValue: skani estimates ANI and aligned fractions and can reuse primary edges. fastANI estimates ANI from fragments. ANIn aligns with nucmer. ANImf also filters alignments. gANI compares predicted coding regions with ANIcalculator and goANI uses NSimScan.\nIf omitted: The released CLI selects skani for the secondary stage as well as for the primary stage.\nConditions: The fixed runtime has skani, fastANI and nucmer. ANIcalculator and NSimScan are absent. A greedy secondary comparison requires explicit fastANI.\nExample: ANImf selects filtered whole-assembly alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--S_algorithm"
          },
          "taffish:nativeDefault": {
            "doc": "The released CLI selects skani for the secondary stage as well as for the primary stage."
          }
        },
        {
          "id": "primary_algorithm",
          "label": "Primary comparison algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "MASH",
                "skani"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--primary_algorithm"
          },
          "doc": "Purpose: Choose how to build the first set of genome groups.\nValue: skani computes a sparse list of above-screen pairs. MASH calculates sketch distances across the input and supports the dense legacy linkage path.\nIf omitted: Use skani, with single-linkage connected components.\nConditions: Sparse Mdb.csv can omit an input lacking any reported pair. Bdb.csv and Cdb.csv retain the inventory and assignment. Primary and secondary skani can reuse the same comparisons.\nExample: Select MASH and average primary linkage to request the earlier grouping method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_algorithm"
          },
          "taffish:nativeDefault": {
            "doc": "Use skani, with single-linkage connected components."
          }
        },
        {
          "id": "no_reuse_primary_comparisons",
          "label": "Recompute secondary skani comparisons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--no_reuse_primary_comparisons"
          },
          "doc": "Purpose: Request a separate within-cluster skani calculation even when primary skani edges are available.\nValue: Enable --no_reuse_primary_comparisons without a value.\nIf omitted: Reuse eligible primary skani edges when both stages use skani.\nConditions: Applies when both algorithms are skani and the primary edge table contains directional alignment coverage. Greedy comparisons, skipped primary or MASH primary take other paths.\nExample: Enable the switch and compare Ndb.csv with the default reuse run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_reuse_primary_comparisons"
          },
          "taffish:nativeDefault": {
            "doc": "Reuse eligible primary skani edges when both stages use skani."
          }
        },
        {
          "id": "primary_skani_min_af",
          "label": "Minimum aligned percentage for a primary edge",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--primary_skani_min_af"
          },
          "doc": "Purpose: Require sufficient alignment before adding a primary skani edge.\nValue: A percentage from 0 to 100. Secondary cov_thresh uses a fraction from 0 to 1.\nIf omitted: Require 15 percent alignment on at least one side.\nConditions: The primary filter is applied after skani has emitted candidate edges. The invocation's emission cutoff can be lower so eligible secondary pairs remain available.\nExample: 50 requires alignment of at least half of one genome, or half of each when the both-directions switch is enabled.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_skani_min_af"
          },
          "taffish:nativeDefault": {
            "doc": "Require 15 percent alignment on at least one side."
          }
        },
        {
          "id": "primary_skani_min_af_both",
          "label": "Require primary coverage in both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--primary_skani_min_af_both"
          },
          "doc": "Purpose: Test the aligned percentage of each assembly in a primary skani pair.\nValue: Enable the switch without a value.\nIf omitted: A pair can form a primary edge when one direction reaches primary_skani_min_af.\nConditions: Only applies to primary skani. A short assembly contained in a longer one may pass one-direction coverage and fail the two-direction criterion.\nExample: Enable with --primary_skani_min_af 50 to compare the two primary assignments for the contained-fragment test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_skani_min_af_both"
          },
          "taffish:nativeDefault": {
            "doc": "A pair can form a primary edge when one direction reaches primary_skani_min_af."
          }
        },
        {
          "id": "MASH_sketch",
          "label": "Mash sketch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--MASH_sketch"
          },
          "doc": "Purpose: Set the number of hashes requested for each primary-stage Mash sketch.\nValue: A positive integer hash count.\nIf omitted: dRep requests 1000 hashes.\nConditions: Has an effect when Mash comparisons are performed. A reused work directory can already contain sketches.\nExample: 1500 asks for sketches of up to 1500 hashes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--MASH_sketch",
            "short": "-ms"
          },
          "taffish:nativeDefault": {
            "doc": "dRep requests 1000 hashes."
          }
        },
        {
          "id": "SkipMash",
          "label": "Bypass primary comparison",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--SkipMash"
          },
          "doc": "Purpose: Place all assemblies in one primary group for the next stage.\nValue: Enable the switch without a value.\nIf omitted: Run the selected primary comparisons, normally skani.\nConditions: The primary pair table can be a header-only Blank table when this stage is skipped. Secondary comparisons can then span the entire input set.\nExample: Enable --SkipMash to compare the two example assemblies directly in the secondary stage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SkipMash"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected primary comparisons, normally skani."
          }
        },
        {
          "id": "SkipSecondary",
          "label": "Keep primary groups only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--SkipSecondary"
          },
          "doc": "Purpose: Use primary clustering alone and skip secondary ANI comparisons.\nValue: Enable the switch without a value.\nIf omitted: Perform the selected secondary comparisons.\nConditions: Ndb.csv has a Blank header and no pair measurements. During dereplication a positive centrality weight is reset to zero in this mode.\nExample: Enable --SkipSecondary to inspect primary groups on their own.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SkipSecondary"
          },
          "taffish:nativeDefault": {
            "doc": "Perform the selected secondary comparisons."
          }
        },
        {
          "id": "skani_extra",
          "label": "Extra skani options as one dRep argument",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass additional skani triangle settings through dRep.\nValue: Enter the full joined argument beginning --skani_extra= and followed by the desired option text. This form sends the complete string as one quoted native word.\nIf omitted: No extra settings are added.\nConditions: The release splits the value on literal spaces for skani. Use one space between simple option words. The equals sign also lets argparse accept a single dash-leading value. The form cannot check the prefix or choices inside this string.\nExample: --skani_extra=--small-genomes is one dRep argument.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skani_extra"
          },
          "taffish:nativeDefault": {
            "doc": "No extra settings are added."
          }
        },
        {
          "id": "n_PRESET",
          "label": "Nucmer preset requested",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "normal",
                "tight"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--n_PRESET"
          },
          "doc": "Purpose: Select the named preset offered by the dRep parser for nucmer-based secondary comparisons.\nValue: normal denotes the usual settings. tight is described as restricting matches to more conserved regions.\nIf omitted: The CLI records normal.\nConditions: This release stores n_PRESET but tests n_preset when applying overrides. It can record tight while emitting the same nucmer settings. Inspect actual command logs when parameter settings matter.\nExample: tight selects the named parser value for an ANIn comparison.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n_PRESET"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI records normal."
          }
        },
        {
          "id": "P_ani",
          "label": "Primary similarity cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--P_ani"
          },
          "doc": "Purpose: Group assemblies by the selected primary method and similarity cutoff.\nValue: A fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.9.\nConditions: Applied to primary clustering. The implementation warns when given a value above 1. Recorded linkage thresholds can be distances, calculated as one minus similarity.\nExample: 0.9 represents 90 percent similarity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--P_ani",
            "short": "-pa"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.9."
          }
        },
        {
          "id": "S_ani",
          "label": "Secondary ANI cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--S_ani"
          },
          "doc": "Purpose: Define the similarity cutoff for secondary clusters.\nValue: An ANI fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.95.\nConditions: Applies with secondary comparisons, alongside minimum alignment coverage. Cdb.csv may store its complementary linkage distance.\nExample: 0.97 represents 97 percent ANI.",
          "taffish:cli": {
            "origin": "local",
            "long": "--S_ani",
            "short": "-sa"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.95."
          }
        },
        {
          "id": "cov_thresh",
          "label": "Minimum alignment coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--cov_thresh"
          },
          "doc": "Purpose: Set the minimum compared fraction used when grouping assemblies by secondary results.\nValue: A fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.1.\nConditions: The coverage measure depends on the selected algorithm. Read alignment_coverage alongside ani in Ndb.csv.\nExample: 0.2 requires coverage of at least one fifth on the selected measure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov_thresh",
            "short": "-nc"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.1."
          }
        },
        {
          "id": "coverage_method",
          "label": "Pair coverage formula",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "larger",
                "total"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--coverage_method"
          },
          "doc": "Purpose: Choose how nucmer comparisons express the aligned portion of a pair.\nValue: total uses twice the aligned length divided by the sum of both lengths. larger uses the larger of the two individual covered fractions.\nIf omitted: Use larger.\nConditions: This choice applies to ANIn and ANImf. Other backends report their own coverage measure.\nExample: Choose total to express aligned sequence relative to the combined length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coverage_method",
            "short": "-cm"
          },
          "taffish:nativeDefault": {
            "doc": "Use larger."
          }
        },
        {
          "id": "clusterAlg",
          "label": "Hierarchical linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "average",
                "centroid",
                "complete",
                "median",
                "single",
                "ward",
                "weighted"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--clusterAlg"
          },
          "doc": "Purpose: Choose the agglomerative linkage method for conventional secondary clustering.\nValue: single uses the nearest pair, complete the farthest, average the mean pairwise distance, and weighted the equally weighted subcluster distances. centroid and median use centroid-based distances. ward minimizes the increase in within-cluster variance.\nIf omitted: Use average linkage.\nConditions: Multiround primary merging and greedy clustering have their own grouping semantics. Read the recorded cluster_method in the membership table.\nExample: complete selects farthest-neighbor linkage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--clusterAlg"
          },
          "taffish:nativeDefault": {
            "doc": "Use average linkage."
          }
        },
        {
          "id": "primary_clusterAlg",
          "label": "Primary clustering linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "average",
                "centroid",
                "complete",
                "median",
                "single",
                "ward",
                "weighted"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--primary_clusterAlg"
          },
          "doc": "Purpose: Select the linkage for primary grouping when the comparison path supports it.\nValue: single uses connected components; complete, average, weighted, centroid, median and ward select the corresponding hierarchical methods on the MASH dense path.\nIf omitted: Use single. Secondary clusterAlg independently defaults to average.\nConditions: Primary skani always computes single-linkage connected components. For non-single primary linkage choose MASH. A different primary linkage requests dense processing and can increase memory use.\nExample: Use average together with --primary_algorithm MASH for a dense primary tree.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_clusterAlg"
          },
          "taffish:nativeDefault": {
            "doc": "Use single. Secondary clusterAlg independently defaults to average."
          }
        },
        {
          "id": "classic_primary_clustering",
          "label": "Dense primary Mash clustering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--classic_primary_clustering"
          },
          "doc": "Purpose: Request the classic dense primary clustering implementation.\nValue: Enable this switch without a value.\nIf omitted: The MASH path normally streams single linkage. A non-single method already needs the dense path.\nConditions: The switch applies on MASH primary. Sparse primary skani still uses connected components. For modest skani inputs the implementation can build an additional linkage for drawing.\nExample: Enable with MASH and average primary linkage to inspect the dense primary result.",
          "taffish:cli": {
            "origin": "local",
            "long": "--classic_primary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "The MASH path normally streams single linkage. A non-single method already needs the dense path."
          }
        },
        {
          "id": "multiround_primary_clustering",
          "label": "Chunked primary clustering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--multiround_primary_clustering"
          },
          "doc": "Purpose: Partition primary comparisons into chunks and merge chunk-level groups for a large input set.\nValue: Enable the switch without a value.\nIf omitted: Use the ordinary primary-clustering path.\nConditions: Chunking applies to primary MASH. Primary skani logs that this switch is ignored. On MASH the chunk size determines whether splitting occurs, which can affect membership.\nExample: Use this with --primary_chunksize for a chunked primary run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multiround_primary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Use the ordinary primary-clustering path."
          }
        },
        {
          "id": "primary_chunksize",
          "label": "Assemblies per primary chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--primary_chunksize"
          },
          "doc": "Purpose: Limit the number of assemblies processed together on the multiround primary path.\nValue: A positive integer number of assemblies.\nIf omitted: Use 5000.\nConditions: This setting affects MASH multiround primary clustering when the input exceeds the chunk size.\nExample: 1 exercises the chunk boundary on the two-assembly test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_chunksize"
          },
          "taffish:nativeDefault": {
            "doc": "Use 5000."
          }
        },
        {
          "id": "greedy_secondary_clustering",
          "label": "Greedy secondary grouping",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--greedy_secondary_clustering"
          },
          "doc": "Purpose: Compare each assembly with existing representatives while constructing secondary groups.\nValue: Enable the switch without a value.\nIf omitted: Use the conventional within-primary-cluster comparison.\nConditions: The implemented greedy comparison uses fastANI. Ndb.csv need not contain both directions of every pair. The test run recorded one comparison for two assemblies.\nExample: Enable with fastANI to run the greedy secondary example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--greedy_secondary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Use the conventional within-primary-cluster comparison."
          }
        },
        {
          "id": "run_tertiary_clustering",
          "label": "Tertiary clustering flag",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--run_tertiary_clustering"
          },
          "doc": "Purpose: Identify a shared parser switch restricted to the dereplication operation.\nValue: The parser accepts a switch without a value.\nIf omitted: Compare proceeds normally.\nConditions: The released controller rejects this flag for compare before the clustering workflow. Use the dereplicate entry for tertiary analysis.\nExample: Omit this flag for compare. The tertiary example is on the dereplicate entry.",
          "taffish:cli": {
            "origin": "local",
            "long": "--run_tertiary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Compare proceeds normally."
          }
        },
        {
          "id": "gen_warnings",
          "label": "Cluster warning request",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--gen_warnings"
          },
          "doc": "Purpose: Pass the shared option accepted by the comparison parser.\nValue: Enable the switch without a value.\nIf omitted: Compare runs its warning evaluation even when the switch is omitted.\nConditions: The flag controls the optional warning evaluation for dereplicate. Compare already evaluates warnings and writes log/warnings.txt.\nExample: A comparison without --gen_warnings still writes the warnings file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gen_warnings"
          },
          "taffish:nativeDefault": {
            "doc": "Compare runs its warning evaluation even when the switch is omitted."
          }
        },
        {
          "id": "warn_dist",
          "label": "Distance window for warnings",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--warn_dist"
          },
          "doc": "Purpose: Set the window around the clustering distance at which borderline groups get flagged.\nValue: A numeric distance difference. This is a diagnostic setting.\nIf omitted: Use 0.25.\nConditions: Used when cluster warnings are evaluated and the needed clustering information exists.\nExample: 0.1 sets a narrower warning window.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_dist"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.25."
          }
        },
        {
          "id": "warn_sim",
          "label": "Winner similarity warning threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--warn_sim"
          },
          "doc": "Purpose: Set the similarity above which stored comparisons between different representatives can trigger warnings.\nValue: A similarity fraction.\nIf omitted: Use 0.98.\nConditions: The winner-pair tests read Wmdb and Wndb when those tables exist. This option alone does not compute winner comparisons.\nExample: 0.99 flags sufficiently similar stored winner pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_sim"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.98."
          }
        },
        {
          "id": "warn_aln",
          "label": "Winner coverage warning threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--warn_aln"
          },
          "doc": "Purpose: Set the aligned fraction required for the warning on a stored pair of representatives.\nValue: A numeric fraction, tested with winner-to-winner alignment coverage.\nIf omitted: Use 0.25.\nConditions: Requires the winner comparison tables and applies together with warn_sim.\nExample: 0.3 requires more than 30 percent aligned coverage before this warning.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_aln"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.25."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Program messages may appear on stdout. Read numeric results in the named work directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "results_directory",
          "type": "Directory",
          "label": "dRep work directory",
          "doc": "Collected relative result directory. Contents can include intermediate data, tables, command logs, plots and representative FASTAs.",
          "outputBinding": {
            "glob": "$(inputs.work_directory)"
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
          "doc": "Program messages may appear on stdout. Read numeric results in the named work directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Pair tables and membership from artificial FASTAs, a path list and a populated work directory on ARM64."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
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
            "key": "group-1",
            "label": "Positional arguments",
            "inputs": [
              {
                "input": "work_directory"
              }
            ]
          },
          {
            "key": "group-2",
            "label": "System parameters",
            "inputs": [
              {
                "input": "processors"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "group-3",
            "label": "Genome input",
            "inputs": [
              {
                "input": "genomes"
              }
            ]
          },
          {
            "key": "group-4",
            "label": "Genome comparison options",
            "inputs": [
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              }
            ]
          },
          {
            "key": "group-5",
            "label": "Genome clustering options",
            "inputs": [
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              }
            ]
          },
          {
            "key": "group-6",
            "label": "Greedy clustering options",
            "inputs": [
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              }
            ]
          },
          {
            "key": "group-7",
            "label": "Warnings",
            "inputs": [
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "greedy-fastani",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "S_algorithm"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "S_algorithm"
                  },
                  "value": "fastANI"
                }
              ]
            },
            "doc": "Greedy secondary comparisons require explicit fastANI. The default secondary algorithm is skani.",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "greedy_secondary_clustering"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "SkipSecondary"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "compare-no-tertiary",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "run_tertiary_clustering"
                }
              }
            },
            "doc": "The released controller accepts tertiary clustering only for dereplicate.",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "files",
            "label": "Compare FASTA files",
            "doc": "Give the new directory and the assembly FASTAs. Both comparison stages default to skani. Read data_tables/Cdb.csv for membership and Ndb.csv for measured ANI and coverage.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the new directory and the assembly FASTAs. Both comparison stages default to skani. Read data_tables/Cdb.csv for membership and Ndb.csv for measured ANI and coverage.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "comparison"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "alignment",
                "doc": "Use filtered alignments, total coverage and explicit cutoffs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "align"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "S_algorithm"
                    },
                    "value": "ANImf"
                  },
                  {
                    "ref": {
                      "input": "P_ani"
                    },
                    "value": 0.9
                  },
                  {
                    "ref": {
                      "input": "S_ani"
                    },
                    "value": 0.97
                  },
                  {
                    "ref": {
                      "input": "cov_thresh"
                    },
                    "value": 0.2
                  },
                  {
                    "ref": {
                      "input": "coverage_method"
                    },
                    "value": "total"
                  },
                  {
                    "ref": {
                      "input": "clusterAlg"
                    },
                    "value": "complete"
                  },
                  {
                    "ref": {
                      "input": "primary_algorithm"
                    },
                    "value": "MASH"
                  },
                  {
                    "ref": {
                      "input": "MASH_sketch"
                    },
                    "value": 1500
                  }
                ]
              },
              {
                "key": "sparse",
                "doc": "Retain all three inputs in Bdb and inspect the sparse primary edges.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "sparse"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      },
                      {
                        "class": "File",
                        "location": "c.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "recompute",
                "doc": "Compute secondary skani separately from primary and compare the recorded pairs.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "recompute"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "no_reuse_primary_comparisons"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "dense",
                "doc": "Use classic MASH primary and fastANI secondary with separate linkage choices.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "dense"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "primary_algorithm"
                    },
                    "value": "MASH"
                  },
                  {
                    "ref": {
                      "input": "classic_primary_clustering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "primary_clusterAlg"
                    },
                    "value": "average"
                  },
                  {
                    "ref": {
                      "input": "S_algorithm"
                    },
                    "value": "fastANI"
                  }
                ]
              },
              {
                "key": "greedy",
                "doc": "Compare to existing representatives on the fastANI greedy path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "greedy"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "greedy_secondary_clustering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "S_algorithm"
                    },
                    "value": "fastANI"
                  }
                ]
              },
              {
                "key": "skip-primary",
                "doc": "Group all assemblies together for the secondary comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "all-pairs"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "SkipMash"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "S_algorithm"
                    },
                    "value": "ANIn"
                  },
                  {
                    "ref": {
                      "input": "n_PRESET"
                    },
                    "value": "tight"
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
                "key": "select-files",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "SkipSecondary"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "coverage",
            "label": "Compare both directions of primary coverage",
            "doc": "Use a small assembly contained in a much longer one to inspect direction-specific aligned fractions. Read Mdb.csv in each direction and Cdb.csv for the resulting primary groups.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "debug"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "primary_skani_min_af"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use a small assembly contained in a much longer one to inspect direction-specific aligned fractions. Read Mdb.csv in each direction and Cdb.csv for the resulting primary groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "either"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "contained.fa"
                      },
                      {
                        "class": "File",
                        "location": "long.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "primary_algorithm"
                    },
                    "value": "skani"
                  },
                  {
                    "ref": {
                      "input": "primary_skani_min_af"
                    },
                    "value": 50
                  }
                ]
              },
              {
                "key": "both",
                "doc": "Require at least 50 percent in each direction and inspect the change in primary groups.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "both"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "contained.fa"
                      },
                      {
                        "class": "File",
                        "location": "long.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "primary_skani_min_af"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "primary_skani_min_af_both"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "extra",
                "doc": "Pass the joined flag accepted by argparse to skani triangle.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "extra"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "contained.fa"
                      },
                      {
                        "class": "File",
                        "location": "long.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "primary_skani_min_af"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "skani_extra"
                    },
                    "value": "--skani_extra=--small-genomes"
                  }
                ]
              },
              {
                "key": "extra-words",
                "doc": "Supply two skani switches in one argument to dRep.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "extra-words"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "contained.fa"
                      },
                      {
                        "class": "File",
                        "location": "long.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "primary_skani_min_af"
                    },
                    "value": 50
                  },
                  {
                    "ref": {
                      "input": "skani_extra"
                    },
                    "value": "--skani_extra=--small-genomes --no-learned-ani"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coverage",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "primary_skani_min_af"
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
                              "input": "primary_algorithm"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "primary_algorithm"
                          },
                          "value": "skani"
                        }
                      ]
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "SkipMash"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "list",
            "label": "Compare assemblies listed in a file",
            "doc": "Supply one path list. Every line must resolve to a FASTA in the process environment. A caller staging only the list must also make its referenced files available.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply one path list. Every line must resolve to a FASTA in the process environment. A caller staging only the list must also make its referenced files available.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "list-comparison"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "genomes.list"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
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
                        "input": "genomes"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "genomes"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "primary",
            "label": "Keep primary groups alone",
            "doc": "Use this when you need primary group assignments alone. The secondary comparison table is a header-only placeholder.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "SkipSecondary"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this when you need primary group assignments alone. The secondary comparison table is a header-only placeholder.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "primary"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "SkipSecondary"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "chunked",
                "doc": "Process primary comparisons in chunks and inspect the assignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "chunked"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "SkipSecondary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "primary_algorithm"
                    },
                    "value": "MASH"
                  },
                  {
                    "ref": {
                      "input": "multiround_primary_clustering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "primary_chunksize"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-primary",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "SkipSecondary"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "resume",
            "label": "Resume a populated work directory",
            "doc": "Provide a writable working copy with data_tables/Bdb.csv and access to the original FASTA paths stored in it. Omit the genome list. The example requires a pre-populated directory named resume-work in the caller's working directory. A new isolated CWL job must arrange that prerequisite. Debug mode can read previously stored cluster tables. Inspect the log before reusing results with different settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "genomes"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "processors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a writable working copy with data_tables/Bdb.csv and access to the original FASTA paths stored in it. Omit the genome list. The example requires a pre-populated directory named resume-work in the caller's working directory. A new isolated CWL job must arrange that prerequisite. Debug mode can read previously stored cluster tables. Inspect the log before reusing results with different settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "resume-work"
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "genomes"
                        }
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "genomes"
                      },
                      "min": 0,
                      "max": 0
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Program messages may appear on stdout. Read numeric results in the named work directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "workspace",
            "label": "Writable work directory",
            "doc": "Read data_tables/ for results and log/logger.log for diagnostics. Pass a fresh directory for new data. A resumed work directory can replace old files.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "assignments",
            "label": "Genome inventory and clusters",
            "doc": "Read Bdb.csv and Cdb.csv for all retained assemblies, including singletons absent from Mdb.csv. Cdb.csv gives primary and secondary membership. With secondary clustering skipped, comparison_algorithm can read MASH even when primary clustering ran skani. Check log/logger.log and the alignment_coverage column of Mdb.csv for this run. Linkage thresholds can be stored as 1 minus similarity.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "pairs",
            "label": "Pairwise comparison tables",
            "doc": "In the default skani path Mdb.csv lists sparse directed primary pairs, including similarity and alignment_coverage for genome1. An unreported pair or input can be absent. For secondary results read Ndb.csv, reference, querry, ani and alignment_coverage. These values are fractions. A skipped stage can leave a header-only Blank table.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "figures",
            "label": "Clustering figures",
            "doc": "Inspect figures/ for available PDF plots. Some algorithms, small data sets or skipped stages omit individual plots. Some plots retain legacy MASH labels even during skani runs. Use the command, log and tables to identify the method.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "warnings",
            "label": "Cluster warning report",
            "doc": "Read log/warnings.txt. A completed report may be empty or consist of a newline. It contains cluster diagnostics.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/compare-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
      "id": "#dereplicate",
      "class": "CommandLineTool",
      "label": "Select representative assemblies",
      "doc": "Filter the input set, cluster it and keep one representative per secondary cluster. Judge completion from the winner table and copied FASTAs.",
      "baseCommand": [
        "taf-drep",
        "dRep",
        "dereplicate"
      ],
      "inputs": [
        {
          "id": "work_directory",
          "label": "dRep working directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 1,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create a work directory or resume a previous dRep run in a writable copy.\nValue: A directory path. Use a fresh relative name for a new CWL job.\nIf omitted: A work directory is required for this command.\nConditions: For reuse, preserve data_tables/Bdb.csv and read access to the original FASTAs at its recorded locations. Existing tables, clusters and plots can be overwritten. A fresh CWL work directory has no previous dRep state unless the caller supplies it.\nExample: comparison stores the tables and figures for a new comparison."
        },
        {
          "id": "processors",
          "label": "Worker threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--processors"
          },
          "doc": "Purpose: Set the worker count for comparison processes that support parallelism.\nValue: A positive integer thread count.\nIf omitted: The command requests 6 workers.\nConditions: Available CPU, memory and the selected comparison implementation bound useful parallelism.\nExample: 1 uses one worker on the two-file fixture.",
          "taffish:cli": {
            "origin": "local",
            "long": "--processors",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The command requests 6 workers."
          }
        },
        {
          "id": "debug",
          "label": "Debug output and cache reuse",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--debug"
          },
          "doc": "Purpose: Record extra diagnostic output and allow the cluster controller to reuse intermediate tables.\nValue: Enable the switch without a value.\nIf omitted: Use normal logging and recompute cluster stages without the debug table-reuse shortcut.\nConditions: Debug mode may reload existing primary and secondary tables. Verify the original inputs and parameters and inspect log/logger.log when resuming.\nExample: Enable on a fresh comparison to retain detailed command logs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "Use normal logging and recompute cluster stages without the debug table-reuse shortcut."
          }
        },
        {
          "id": "genomes",
          "label": "Assembly files or path list",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--genomes",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Identify the assemblies to register in the work directory.\nValue: One FASTA per array item, or exactly one text file listing one accessible assembly path per line. Keep FASTA basenames unique.\nIf omitted: dRep reads the existing data_tables/Bdb.csv. An empty new work directory has no genome inventory.\nConditions: Provide new inputs only when the target has no Bdb. A manifest supplies paths as seen by the running process. Staging the manifest alone does not stage its referenced assemblies.\nExample: Supply [a.fa, b.fa] directly, or [genomes.list] when every listed path is accessible.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomes",
            "short": "-g"
          }
        },
        {
          "id": "length",
          "label": "Minimum assembly length",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--length"
          },
          "doc": "Purpose: Filter assemblies by their total length before comparison and selection.\nValue: A numeric length in base pairs.\nIf omitted: Use 50000 bp.\nConditions: Lengths at the stated cutoff pass. The code only invokes length filtering for a cutoff greater than one. This check can still apply when quality filtering is skipped.\nExample: 50000 retains the 90000 bp test assemblies.",
          "taffish:cli": {
            "origin": "local",
            "long": "--length",
            "short": "-l"
          },
          "taffish:nativeDefault": {
            "doc": "Use 50000 bp."
          }
        },
        {
          "id": "completeness",
          "label": "Minimum completeness",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--completeness"
          },
          "doc": "Purpose: Filter out assemblies with reported completeness below this threshold.\nValue: A percentage on the 0 to 100 scale.\nIf omitted: Use 75 percent.\nConditions: Zero or --ignoreGenomeQuality bypasses this filter. If a single genome survives, use --centrality_weight 0 or skip secondary clustering to write its winner record. genomeInformation.csv can retain the quality row for a filtered-out genome. Bdb.csv and Sdb.csv list the retained genomes.\nExample: 80 retains assemblies with reported completeness of at least 80 percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--completeness",
            "short": "-comp"
          },
          "taffish:nativeDefault": {
            "doc": "Use 75 percent."
          }
        },
        {
          "id": "contamination",
          "label": "Maximum contamination",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--contamination"
          },
          "doc": "Purpose: Filter out assemblies with reported contamination above the cutoff.\nValue: A percentage on the 0 to 100 scale.\nIf omitted: Use 25 percent.\nConditions: Zero disables this contamination filter in this release. It does not require zero contamination. The filter is also bypassed by --ignoreGenomeQuality.\nExample: 10 permits contamination estimates of up to 10 percent.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contamination",
            "short": "-con"
          },
          "taffish:nativeDefault": {
            "doc": "Use 25 percent."
          }
        },
        {
          "id": "ignoreGenomeQuality",
          "label": "Skip completeness and contamination",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--ignoreGenomeQuality"
          },
          "doc": "Purpose: Omit quality assessment and its filters when running selection.\nValue: Enable the switch without a value.\nIf omitted: Use supplied or retained quality information, or attempt to run CheckM.\nConditions: Length filtering still applies. Scoring can still use log10 N50, log10 size, centrality and extra weights. Quality columns may be absent.\nExample: Enable for the artificial fixtures when testing the workflow without a quality table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignoreGenomeQuality"
          },
          "taffish:nativeDefault": {
            "doc": "Use supplied or retained quality information, or attempt to run CheckM."
          }
        },
        {
          "id": "genomeInfo",
          "label": "Assembly quality table",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--genomeInfo",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read precomputed assembly quality values for filtering and representative scoring.\nValue: A CSV or TSV with genome, completeness and contamination. Percentages including optional strain_heterogeneity use 0 to 100. This release also detects semicolon and pipe delimiters and raw CheckM1 and CheckM2 column names.\nIf omitted: Read a usable genomeInfo or Chdb from the work directory, or try CheckM.\nConditions: Supply every assembly basename. One stripped extension is restored for unambiguous names. Raw CheckM2 uses Completeness, then Completeness_General or Completeness_Specific when necessary. Incomplete tables can invoke unavailable CheckM. Audit genomeInformation.csv, Sdb.csv and Wdb.csv.\nExample: quality.csv contains one record for a.fa and one for b.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genomeInfo"
          }
        },
        {
          "id": "checkM_method",
          "label": "Quality assessment method",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "lineage_wf",
                "taxonomy_wf"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--checkM_method"
          },
          "doc": "Purpose: Pass the selected method to dRep's CheckM stage when it must generate quality estimates.\nValue: lineage_wf selects lineage-specific markers. taxonomy_wf uses the taxonomy-based workflow.\nIf omitted: The parser selects lineage_wf.\nConditions: CheckM and its database are absent from this release image. This setting is inactive when a complete quality table is supplied or quality assessment is skipped.\nExample: taxonomy_wf names the alternative if CheckM is available in a separately prepared environment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkM_method"
          },
          "taffish:nativeDefault": {
            "doc": "The parser selects lineage_wf."
          }
        },
        {
          "id": "set_recursion",
          "label": "CheckM-stage recursion limit",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--set_recursion"
          },
          "doc": "Purpose: Set Python's recursion limit before invoking the quality workflow.\nValue: An integer limit as accepted by Python. Zero leaves the interpreter's current limit in place.\nIf omitted: The release parser supplies the text 0 and leaves the limit unchanged.\nConditions: Only read on the CheckM path. The bundled runtime has no CheckM executable. Excessive recursion limits can destabilize the interpreter.\nExample: 2000 is the higher limit shown by the release help.",
          "taffish:cli": {
            "origin": "local",
            "long": "--set_recursion"
          },
          "taffish:nativeDefault": {
            "doc": "The release parser supplies the text 0 and leaves the limit unchanged."
          }
        },
        {
          "id": "checkm_group_size",
          "label": "Assemblies per quality batch",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--checkm_group_size"
          },
          "doc": "Purpose: Divide assemblies into batches for external CheckM quality assessment.\nValue: A positive integer assembly count per group.\nIf omitted: Use 2000.\nConditions: Larger batches use more memory. It has no effect on the supplied-table or quality-skipping examples.\nExample: 1000 would assess at most one thousand assemblies at once when CheckM is available.",
          "taffish:cli": {
            "origin": "local",
            "long": "--checkm_group_size"
          },
          "taffish:nativeDefault": {
            "doc": "Use 2000."
          }
        },
        {
          "id": "S_algorithm",
          "label": "Secondary comparison algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "ANImf",
                "ANIn",
                "fastANI",
                "gANI",
                "goANI",
                "skani"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--S_algorithm"
          },
          "doc": "Purpose: Choose the measurement used to compare assemblies within each primary cluster.\nValue: skani estimates ANI and aligned fractions and can reuse primary edges. fastANI estimates ANI from fragments. ANIn aligns with nucmer. ANImf also filters alignments. gANI compares predicted coding regions with ANIcalculator and goANI uses NSimScan.\nIf omitted: The released CLI selects skani for the secondary stage as well as for the primary stage.\nConditions: The fixed runtime has skani, fastANI and nucmer. ANIcalculator and NSimScan are absent. A greedy secondary comparison requires explicit fastANI.\nExample: ANImf selects filtered whole-assembly alignment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--S_algorithm"
          },
          "taffish:nativeDefault": {
            "doc": "The released CLI selects skani for the secondary stage as well as for the primary stage."
          }
        },
        {
          "id": "primary_algorithm",
          "label": "Primary comparison algorithm",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "MASH",
                "skani"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--primary_algorithm"
          },
          "doc": "Purpose: Choose how to build the first set of genome groups.\nValue: skani computes a sparse list of above-screen pairs. MASH calculates sketch distances across the input and supports the dense legacy linkage path.\nIf omitted: Use skani, with single-linkage connected components.\nConditions: Sparse Mdb.csv can omit an input lacking any reported pair. Bdb.csv and Cdb.csv retain the inventory and assignment. Primary and secondary skani can reuse the same comparisons.\nExample: Select MASH and average primary linkage to request the earlier grouping method.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_algorithm"
          },
          "taffish:nativeDefault": {
            "doc": "Use skani, with single-linkage connected components."
          }
        },
        {
          "id": "no_reuse_primary_comparisons",
          "label": "Recompute secondary skani comparisons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--no_reuse_primary_comparisons"
          },
          "doc": "Purpose: Request a separate within-cluster skani calculation even when primary skani edges are available.\nValue: Enable --no_reuse_primary_comparisons without a value.\nIf omitted: Reuse eligible primary skani edges when both stages use skani.\nConditions: Applies when both algorithms are skani and the primary edge table contains directional alignment coverage. Greedy comparisons, skipped primary or MASH primary take other paths.\nExample: Enable the switch and compare Ndb.csv with the default reuse run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no_reuse_primary_comparisons"
          },
          "taffish:nativeDefault": {
            "doc": "Reuse eligible primary skani edges when both stages use skani."
          }
        },
        {
          "id": "primary_skani_min_af",
          "label": "Minimum aligned percentage for a primary edge",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--primary_skani_min_af"
          },
          "doc": "Purpose: Require sufficient alignment before adding a primary skani edge.\nValue: A percentage from 0 to 100. Secondary cov_thresh uses a fraction from 0 to 1.\nIf omitted: Require 15 percent alignment on at least one side.\nConditions: The primary filter is applied after skani has emitted candidate edges. The invocation's emission cutoff can be lower so eligible secondary pairs remain available.\nExample: 50 requires alignment of at least half of one genome, or half of each when the both-directions switch is enabled.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_skani_min_af"
          },
          "taffish:nativeDefault": {
            "doc": "Require 15 percent alignment on at least one side."
          }
        },
        {
          "id": "primary_skani_min_af_both",
          "label": "Require primary coverage in both directions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--primary_skani_min_af_both"
          },
          "doc": "Purpose: Test the aligned percentage of each assembly in a primary skani pair.\nValue: Enable the switch without a value.\nIf omitted: A pair can form a primary edge when one direction reaches primary_skani_min_af.\nConditions: Only applies to primary skani. A short assembly contained in a longer one may pass one-direction coverage and fail the two-direction criterion.\nExample: Enable with --primary_skani_min_af 50 to compare the two primary assignments for the contained-fragment test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_skani_min_af_both"
          },
          "taffish:nativeDefault": {
            "doc": "A pair can form a primary edge when one direction reaches primary_skani_min_af."
          }
        },
        {
          "id": "MASH_sketch",
          "label": "Mash sketch size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--MASH_sketch"
          },
          "doc": "Purpose: Set the number of hashes requested for each primary-stage Mash sketch.\nValue: A positive integer hash count.\nIf omitted: dRep requests 1000 hashes.\nConditions: Has an effect when Mash comparisons are performed. A reused work directory can already contain sketches.\nExample: 1500 asks for sketches of up to 1500 hashes.",
          "taffish:cli": {
            "origin": "local",
            "long": "--MASH_sketch",
            "short": "-ms"
          },
          "taffish:nativeDefault": {
            "doc": "dRep requests 1000 hashes."
          }
        },
        {
          "id": "SkipMash",
          "label": "Bypass primary comparison",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "--SkipMash"
          },
          "doc": "Purpose: Place all assemblies in one primary group for the next stage.\nValue: Enable the switch without a value.\nIf omitted: Run the selected primary comparisons, normally skani.\nConditions: The primary pair table can be a header-only Blank table when this stage is skipped. Secondary comparisons can then span the entire input set.\nExample: Enable --SkipMash to compare the two example assemblies directly in the secondary stage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SkipMash"
          },
          "taffish:nativeDefault": {
            "doc": "Run the selected primary comparisons, normally skani."
          }
        },
        {
          "id": "SkipSecondary",
          "label": "Keep primary groups only",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "--SkipSecondary"
          },
          "doc": "Purpose: Use primary clustering alone and skip secondary ANI comparisons.\nValue: Enable the switch without a value.\nIf omitted: Perform the selected secondary comparisons.\nConditions: Ndb.csv has a Blank header and no pair measurements. During dereplication a positive centrality weight is reset to zero in this mode.\nExample: Enable --SkipSecondary to inspect primary groups on their own.",
          "taffish:cli": {
            "origin": "local",
            "long": "--SkipSecondary"
          },
          "taffish:nativeDefault": {
            "doc": "Perform the selected secondary comparisons."
          }
        },
        {
          "id": "skani_extra",
          "label": "Extra skani options as one dRep argument",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Pass additional skani triangle settings through dRep.\nValue: Enter the full joined argument beginning --skani_extra= and followed by the desired option text. This form sends the complete string as one quoted native word.\nIf omitted: No extra settings are added.\nConditions: The release splits the value on literal spaces for skani. Use one space between simple option words. The equals sign also lets argparse accept a single dash-leading value. The form cannot check the prefix or choices inside this string.\nExample: --skani_extra=--small-genomes is one dRep argument.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skani_extra"
          },
          "taffish:nativeDefault": {
            "doc": "No extra settings are added."
          }
        },
        {
          "id": "n_PRESET",
          "label": "Nucmer preset requested",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "normal",
                "tight"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "--n_PRESET"
          },
          "doc": "Purpose: Select the named preset offered by the dRep parser for nucmer-based secondary comparisons.\nValue: normal denotes the usual settings. tight is described as restricting matches to more conserved regions.\nIf omitted: The CLI records normal.\nConditions: This release stores n_PRESET but tests n_preset when applying overrides. It can record tight while emitting the same nucmer settings. Inspect actual command logs when parameter settings matter.\nExample: tight selects the named parser value for an ANIn comparison.",
          "taffish:cli": {
            "origin": "local",
            "long": "--n_PRESET"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI records normal."
          }
        },
        {
          "id": "P_ani",
          "label": "Primary similarity cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "--P_ani"
          },
          "doc": "Purpose: Group assemblies by the selected primary method and similarity cutoff.\nValue: A fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.9.\nConditions: Applied to primary clustering. The implementation warns when given a value above 1. Recorded linkage thresholds can be distances, calculated as one minus similarity.\nExample: 0.9 represents 90 percent similarity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--P_ani",
            "short": "-pa"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.9."
          }
        },
        {
          "id": "S_ani",
          "label": "Secondary ANI cutoff",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--S_ani"
          },
          "doc": "Purpose: Define the similarity cutoff for secondary clusters.\nValue: An ANI fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.95.\nConditions: Applies with secondary comparisons, alongside minimum alignment coverage. Cdb.csv may store its complementary linkage distance.\nExample: 0.97 represents 97 percent ANI.",
          "taffish:cli": {
            "origin": "local",
            "long": "--S_ani",
            "short": "-sa"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.95."
          }
        },
        {
          "id": "cov_thresh",
          "label": "Minimum alignment coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "--cov_thresh"
          },
          "doc": "Purpose: Set the minimum compared fraction used when grouping assemblies by secondary results.\nValue: A fraction on the 0 to 1 scale.\nIf omitted: The CLI uses 0.1.\nConditions: The coverage measure depends on the selected algorithm. Read alignment_coverage alongside ani in Ndb.csv.\nExample: 0.2 requires coverage of at least one fifth on the selected measure.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov_thresh",
            "short": "-nc"
          },
          "taffish:nativeDefault": {
            "doc": "The CLI uses 0.1."
          }
        },
        {
          "id": "coverage_method",
          "label": "Pair coverage formula",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "larger",
                "total"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "--coverage_method"
          },
          "doc": "Purpose: Choose how nucmer comparisons express the aligned portion of a pair.\nValue: total uses twice the aligned length divided by the sum of both lengths. larger uses the larger of the two individual covered fractions.\nIf omitted: Use larger.\nConditions: This choice applies to ANIn and ANImf. Other backends report their own coverage measure.\nExample: Choose total to express aligned sequence relative to the combined length.",
          "taffish:cli": {
            "origin": "local",
            "long": "--coverage_method",
            "short": "-cm"
          },
          "taffish:nativeDefault": {
            "doc": "Use larger."
          }
        },
        {
          "id": "clusterAlg",
          "label": "Hierarchical linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "average",
                "centroid",
                "complete",
                "median",
                "single",
                "ward",
                "weighted"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "--clusterAlg"
          },
          "doc": "Purpose: Choose the agglomerative linkage method for conventional secondary clustering.\nValue: single uses the nearest pair, complete the farthest, average the mean pairwise distance, and weighted the equally weighted subcluster distances. centroid and median use centroid-based distances. ward minimizes the increase in within-cluster variance.\nIf omitted: Use average linkage.\nConditions: Multiround primary merging and greedy clustering have their own grouping semantics. Read the recorded cluster_method in the membership table.\nExample: complete selects farthest-neighbor linkage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--clusterAlg"
          },
          "taffish:nativeDefault": {
            "doc": "Use average linkage."
          }
        },
        {
          "id": "primary_clusterAlg",
          "label": "Primary clustering linkage",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "average",
                "centroid",
                "complete",
                "median",
                "single",
                "ward",
                "weighted"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--primary_clusterAlg"
          },
          "doc": "Purpose: Select the linkage for primary grouping when the comparison path supports it.\nValue: single uses connected components; complete, average, weighted, centroid, median and ward select the corresponding hierarchical methods on the MASH dense path.\nIf omitted: Use single. Secondary clusterAlg independently defaults to average.\nConditions: Primary skani always computes single-linkage connected components. For non-single primary linkage choose MASH. A different primary linkage requests dense processing and can increase memory use.\nExample: Use average together with --primary_algorithm MASH for a dense primary tree.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_clusterAlg"
          },
          "taffish:nativeDefault": {
            "doc": "Use single. Secondary clusterAlg independently defaults to average."
          }
        },
        {
          "id": "classic_primary_clustering",
          "label": "Dense primary Mash clustering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "--classic_primary_clustering"
          },
          "doc": "Purpose: Request the classic dense primary clustering implementation.\nValue: Enable this switch without a value.\nIf omitted: The MASH path normally streams single linkage. A non-single method already needs the dense path.\nConditions: The switch applies on MASH primary. Sparse primary skani still uses connected components. For modest skani inputs the implementation can build an additional linkage for drawing.\nExample: Enable with MASH and average primary linkage to inspect the dense primary result.",
          "taffish:cli": {
            "origin": "local",
            "long": "--classic_primary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "The MASH path normally streams single linkage. A non-single method already needs the dense path."
          }
        },
        {
          "id": "multiround_primary_clustering",
          "label": "Chunked primary clustering",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "--multiround_primary_clustering"
          },
          "doc": "Purpose: Partition primary comparisons into chunks and merge chunk-level groups for a large input set.\nValue: Enable the switch without a value.\nIf omitted: Use the ordinary primary-clustering path.\nConditions: Chunking applies to primary MASH. Primary skani logs that this switch is ignored. On MASH the chunk size determines whether splitting occurs, which can affect membership.\nExample: Use this with --primary_chunksize for a chunked primary run.",
          "taffish:cli": {
            "origin": "local",
            "long": "--multiround_primary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Use the ordinary primary-clustering path."
          }
        },
        {
          "id": "primary_chunksize",
          "label": "Assemblies per primary chunk",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--primary_chunksize"
          },
          "doc": "Purpose: Limit the number of assemblies processed together on the multiround primary path.\nValue: A positive integer number of assemblies.\nIf omitted: Use 5000.\nConditions: This setting affects MASH multiround primary clustering when the input exceeds the chunk size.\nExample: 1 exercises the chunk boundary on the two-assembly test.",
          "taffish:cli": {
            "origin": "local",
            "long": "--primary_chunksize"
          },
          "taffish:nativeDefault": {
            "doc": "Use 5000."
          }
        },
        {
          "id": "greedy_secondary_clustering",
          "label": "Greedy secondary grouping",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "--greedy_secondary_clustering"
          },
          "doc": "Purpose: Compare each assembly with existing representatives while constructing secondary groups.\nValue: Enable the switch without a value.\nIf omitted: Use the conventional within-primary-cluster comparison.\nConditions: The implemented greedy comparison uses fastANI. Ndb.csv need not contain both directions of every pair. The test run recorded one comparison for two assemblies.\nExample: Enable with fastANI to run the greedy secondary example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--greedy_secondary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Use the conventional within-primary-cluster comparison."
          }
        },
        {
          "id": "run_tertiary_clustering",
          "label": "Recluster representatives",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "--run_tertiary_clustering"
          },
          "doc": "Purpose: Run an additional clustering pass on the representatives selected by dereplication.\nValue: Enable the switch without a value.\nIf omitted: Stop after the standard selection and evaluation.\nConditions: Requires the winner information produced by dereplication. Inspect data/tertiary_clustering, final Cdb.csv and Wdb.csv to verify the additional pass.\nExample: Enable on a dereplication that yields at least two distinct representatives.",
          "taffish:cli": {
            "origin": "local",
            "long": "--run_tertiary_clustering"
          },
          "taffish:nativeDefault": {
            "doc": "Stop after the standard selection and evaluation."
          }
        },
        {
          "id": "completeness_weight",
          "label": "Completeness score weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--completeness_weight"
          },
          "doc": "Purpose: Add completeness times this weight to each quality-aware assembly score.\nValue: A numeric multiplier on completeness percentage points.\nIf omitted: Use 1.\nConditions: Requires quality-aware scoring. The winner is selected within its secondary cluster.\nExample: 1.5 assigns more weight to the provided completeness values.",
          "taffish:cli": {
            "origin": "local",
            "long": "--completeness_weight",
            "short": "-comW"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1."
          }
        },
        {
          "id": "contamination_weight",
          "label": "Contamination penalty",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--contamination_weight"
          },
          "doc": "Purpose: Subtract contamination times this weight from the quality-aware score.\nValue: A numeric multiplier on contamination percentage points.\nIf omitted: Use 5.\nConditions: The penalty is applied before adding the strain-heterogeneity correction. It does not change the hard contamination filter.\nExample: 4 subtracts four points per contamination percentage point.",
          "taffish:cli": {
            "origin": "local",
            "long": "--contamination_weight",
            "short": "-conW"
          },
          "taffish:nativeDefault": {
            "doc": "Use 5."
          }
        },
        {
          "id": "strain_heterogeneity_weight",
          "label": "Strain heterogeneity score weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--strain_heterogeneity_weight"
          },
          "doc": "Purpose: Weight the correction equal to contamination times strain_heterogeneity divided by 100.\nValue: A numeric multiplier on the correction term.\nIf omitted: Use 1.\nConditions: When the strain_heterogeneity column is absent the term uses zero. It is bypassed when quality is ignored.\nExample: 0 omits the correction while retaining the contamination penalty.",
          "taffish:cli": {
            "origin": "local",
            "long": "--strain_heterogeneity_weight",
            "short": "-strW"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1."
          }
        },
        {
          "id": "N50_weight",
          "label": "Assembly N50 score weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--N50_weight"
          },
          "doc": "Purpose: Weight the base-10 logarithm of assembly N50 in the score.\nValue: A numeric multiplier. N50 is calculated in base pairs.\nIf omitted: Use 0.5.\nConditions: Used in both quality-aware and quality-skipping scoring.\nExample: 1 adds log10(N50) to the score.",
          "taffish:cli": {
            "origin": "local",
            "long": "--N50_weight",
            "short": "-N50W"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.5."
          }
        },
        {
          "id": "size_weight",
          "label": "Total length score weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--size_weight"
          },
          "doc": "Purpose: Weight the base-10 logarithm of total assembly length in the score.\nValue: A numeric multiplier on log10 length in base pairs.\nIf omitted: Use 0, giving this term no contribution.\nConditions: Distinct from the length filter. It remains a score term when quality is ignored.\nExample: 0.25 adds one quarter of log10(length).",
          "taffish:cli": {
            "origin": "local",
            "long": "--size_weight",
            "short": "-sizeW"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0, giving this term no contribution."
          }
        },
        {
          "id": "centrality_weight",
          "label": "Cluster centrality weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "--centrality_weight"
          },
          "doc": "Purpose: Add the weighted difference between within-cluster centrality and S_ani to the score.\nValue: A numeric weight. Positive values trigger centrality calculation from the comparisons.\nIf omitted: Use 1.\nConditions: A positive weight is reset to zero when secondary comparison is skipped. When quality filtering leaves one assembly, the default positive weight tries to read a missing reference column and stops before writing winners. Setting this weight to zero lets this release score the survivor.\nExample: 0 removes the contribution of centrality.",
          "taffish:cli": {
            "origin": "local",
            "long": "--centrality_weight",
            "short": "-centW"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1."
          }
        },
        {
          "id": "extra_weight_table",
          "label": "Additional scores by assembly",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 41,
            "prefix": "--extra_weight_table",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Add a user-provided number to the selection score of each matching assembly.\nValue: A tab-delimited file with two columns and no header, containing FASTA basename and numeric extra score.\nIf omitted: Add zero to every score.\nConditions: Unlisted assemblies receive zero. Read Sdb.csv for all scores and Wdb.csv for the representative. This file does not replace the quality CSV.\nExample: extra.tsv assigns an extra score to the row named b.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--extra_weight_table",
            "short": "-extraW"
          }
        },
        {
          "id": "gen_warnings",
          "label": "Cluster warnings",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "--gen_warnings"
          },
          "doc": "Purpose: Write the cluster warning report during dereplication.\nValue: Enable the switch without a value.\nIf omitted: Dereplication performs winner evaluation without requesting the cluster-warning report.\nConditions: Warning thresholds affect diagnostics. The absence of a warning is not a completeness or contamination estimate.\nExample: Enable to inspect log/warnings.txt alongside the winner table.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gen_warnings"
          },
          "taffish:nativeDefault": {
            "doc": "Dereplication performs winner evaluation without requesting the cluster-warning report."
          }
        },
        {
          "id": "warn_dist",
          "label": "Distance window for warnings",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--warn_dist"
          },
          "doc": "Purpose: Set the window around the clustering distance at which borderline groups get flagged.\nValue: A numeric distance difference. This is a diagnostic setting.\nIf omitted: Use 0.25.\nConditions: Used when cluster warnings are evaluated and the needed clustering information exists.\nExample: 0.1 sets a narrower warning window.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_dist"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.25."
          }
        },
        {
          "id": "warn_sim",
          "label": "Winner similarity warning threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "--warn_sim"
          },
          "doc": "Purpose: Set the similarity above which stored comparisons between different representatives can trigger warnings.\nValue: A similarity fraction.\nIf omitted: Use 0.98.\nConditions: The winner-pair tests read Wmdb and Wndb when those tables exist. This option alone does not compute winner comparisons.\nExample: 0.99 flags sufficiently similar stored winner pairs.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_sim"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.98."
          }
        },
        {
          "id": "warn_aln",
          "label": "Winner coverage warning threshold",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "--warn_aln"
          },
          "doc": "Purpose: Set the aligned fraction required for the warning on a stored pair of representatives.\nValue: A numeric fraction, tested with winner-to-winner alignment coverage.\nIf omitted: Use 0.25.\nConditions: Requires the winner comparison tables and applies together with warn_sim.\nExample: 0.3 requires more than 30 percent aligned coverage before this warning.",
          "taffish:cli": {
            "origin": "local",
            "long": "--warn_aln"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.25."
          }
        },
        {
          "id": "skip_plots",
          "label": "Skip result figures",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--skip_plots"
          },
          "doc": "Purpose: Leave the dereplication result tables and representative FASTAs without generating summary plots.\nValue: Enable the switch without a value.\nIf omitted: Request the available plots.\nConditions: Reusing a directory can leave figures from an earlier run. Examine the run log before attributing them to this invocation.\nExample: Enable --skip_plots for a table-only dereplication.",
          "taffish:cli": {
            "origin": "local",
            "long": "--skip_plots"
          },
          "taffish:nativeDefault": {
            "doc": "Request the available plots."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Program messages may appear on stdout. Read numeric results in the named work directory.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "results_directory",
          "type": "Directory",
          "label": "dRep work directory",
          "doc": "Collected relative result directory. Contents can include intermediate data, tables, command logs, plots and representative FASTAs.",
          "outputBinding": {
            "glob": "$(inputs.work_directory)"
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
          "doc": "Program messages may appear on stdout. Read numeric results in the named work directory."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Supplied quality, quality-skipping, scoring and representative files on artificial FASTAs on ARM64."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
          "date": "2026-12-02"
        },
        {
          "kind": "execution",
          "result": "fail",
          "scope": [
            "Fresh quality estimation on ARM64 stops without a winner table because CheckM is missing."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-01/work/cases/missing-quality/stderr",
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
            "key": "group-1",
            "label": "Positional arguments",
            "inputs": [
              {
                "input": "work_directory"
              }
            ]
          },
          {
            "key": "group-2",
            "label": "System parameters",
            "inputs": [
              {
                "input": "processors"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "group-3",
            "label": "Genome input",
            "inputs": [
              {
                "input": "genomes"
              }
            ]
          },
          {
            "key": "group-4",
            "label": "Genome filtering options",
            "inputs": [
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              }
            ]
          },
          {
            "key": "group-5",
            "label": "Genome quality assessment options",
            "inputs": [
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              }
            ]
          },
          {
            "key": "group-6",
            "label": "Genome comparison options",
            "inputs": [
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              }
            ]
          },
          {
            "key": "group-7",
            "label": "Genome clustering options",
            "inputs": [
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              }
            ]
          },
          {
            "key": "group-8",
            "label": "Greedy clustering options",
            "inputs": [
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              }
            ]
          },
          {
            "key": "group-9",
            "label": "Scoring criteria",
            "inputs": [
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              }
            ]
          },
          {
            "key": "group-10",
            "label": "Warnings",
            "inputs": [
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ]
          },
          {
            "key": "group-11",
            "label": "Analyze",
            "inputs": [
              {
                "input": "skip_plots"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "greedy-fastani",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "S_algorithm"
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "S_algorithm"
                  },
                  "value": "fastANI"
                }
              ]
            },
            "doc": "Greedy secondary comparisons require explicit fastANI. The default secondary algorithm is skani.",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "emitted",
                  "ref": {
                    "input": "greedy_secondary_clustering"
                  }
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "emitted",
                    "ref": {
                      "input": "SkipSecondary"
                    }
                  }
                }
              ]
            }
          }
        ],
        "scenarios": [
          {
            "key": "quality",
            "label": "Select representatives using a quality table",
            "doc": "Provide unique FASTA basenames and complete quality records. Read Wdb.csv and dereplicated_genomes/ to find the selected assemblies.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              },
              {
                "input": "skip_plots"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide unique FASTA basenames and complete quality records. Read Wdb.csv and dereplicated_genomes/ to find the selected assemblies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "representatives"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.csv"
                    }
                  }
                ]
              },
              {
                "key": "weighting",
                "doc": "Use explicit filtering and scoring terms, then inspect Sdb.csv for each assembly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "weighted"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "length"
                    },
                    "value": 50000
                  },
                  {
                    "ref": {
                      "input": "completeness"
                    },
                    "value": 80
                  },
                  {
                    "ref": {
                      "input": "contamination"
                    },
                    "value": 10
                  },
                  {
                    "ref": {
                      "input": "completeness_weight"
                    },
                    "value": 1.5
                  },
                  {
                    "ref": {
                      "input": "contamination_weight"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "strain_heterogeneity_weight"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "N50_weight"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "size_weight"
                    },
                    "value": 0.25
                  },
                  {
                    "ref": {
                      "input": "centrality_weight"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "extra_weight_table"
                    },
                    "value": {
                      "class": "File",
                      "location": "extra.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "gen_warnings"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "warn_dist"
                    },
                    "value": 0.1
                  },
                  {
                    "ref": {
                      "input": "warn_sim"
                    },
                    "value": 0.99
                  },
                  {
                    "ref": {
                      "input": "warn_aln"
                    },
                    "value": 0.3
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "one-survivor",
                "doc": "Keep the one assembly at or above 95 percent completeness. Set the centrality weight to zero because there are no secondary pairs for scoring.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "one-survivor"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "completeness"
                    },
                    "value": 95
                  },
                  {
                    "ref": {
                      "input": "centrality_weight"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genomeInfo"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignoreGenomeQuality"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "quality-checkm1",
            "label": "Use a raw CheckM1 table",
            "doc": "Use the tabular report with Bin Id, Completeness and Contamination. Match every input assembly. A missing extension can be restored when there is a unique match.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "skip_plots"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "skip_plots"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the tabular report with Bin Id, Completeness and Contamination. Match every input assembly. A missing extension can be restored when there is a unique match.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "quality-checkm1"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "checkm1.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality-checkm1",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genomeInfo"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignoreGenomeQuality"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "quality-checkm2",
            "label": "Use a raw CheckM2 quality report",
            "doc": "Supply the tabular quality report with Name, Completeness and Contamination. Read the normalized estimates used for scoring in genomeInformation.csv.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "skip_plots"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "skip_plots"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the tabular quality report with Name, Completeness and Contamination. Read the normalized estimates used for scoring in genomeInformation.csv.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "quality-checkm2"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "checkm2.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "general-fallback",
                "doc": "Verify that Completeness_General is selected before Completeness_Specific when the plain column is absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "fallback"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "fallback.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "specific-fallback",
                "doc": "Use the specific completeness column when the plain and general columns are absent.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "specific"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "specific.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality-checkm2",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genomeInfo"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignoreGenomeQuality"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "quality-list",
            "label": "Read assemblies from a path list",
            "doc": "Pass one manifest and a complete quality CSV. The paths in the manifest must be accessible at run time, in addition to the CSV and the manifest itself.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              },
              {
                "input": "skip_plots"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Pass one manifest and a complete quality CSV. The paths in the manifest must be accessible at run time, in addition to the CSV and the manifest itself.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "list-representatives"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "genomes.list"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-quality-list",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1,
                          "max": 1
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "genomeInfo"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignoreGenomeQuality"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "estimate",
            "label": "Request a fresh quality estimate",
            "doc": "With new genomes and no supplied quality table, dRep tries to run CheckM. The fixed ARM64 image reports a missing executable and exits with status zero before writing Wdb.csv or representative FASTAs. Use the supplied-table scenario for quality-aware selection on this image.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              },
              {
                "input": "skip_plots"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "processors"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "With new genomes and no supplied quality table, dRep tries to run CheckM. The fixed ARM64 image reports a missing executable and exits with status zero before writing Wdb.csv or representative FASTAs. Use the supplied-table scenario for quality-aware selection on this image.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "quality-estimate"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "checkM_method"
                    },
                    "value": "lineage_wf"
                  },
                  {
                    "ref": {
                      "input": "set_recursion"
                    },
                    "value": 2000
                  },
                  {
                    "ref": {
                      "input": "checkm_group_size"
                    },
                    "value": 1000
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-estimate",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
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
                          "input": "genomeInfo"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "ignoreGenomeQuality"
                        }
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "no-quality",
            "label": "Select without completeness and contamination",
            "doc": "Use the length and other applicable score terms while skipping quality estimation. The representative FASTAs and Wdb.csv are still produced.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              },
              {
                "input": "skip_plots"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "ignoreGenomeQuality"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the length and other applicable score terms while skipping quality estimation. The representative FASTAs and Wdb.csv are still produced.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "length-selection"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "ignoreGenomeQuality"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "primary-only",
                "doc": "Select with primary groups alone and skip figure generation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "primary-selection"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "ignoreGenomeQuality"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "SkipSecondary"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-no-quality",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "ignoreGenomeQuality"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "tertiary",
            "label": "Recluster selected representatives",
            "doc": "Supply a set yielding multiple representatives, and request a further pass over the winners. The three-assembly fixture includes two similar assemblies and one unrelated artificial assembly.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "skip_plots"
              },
              {
                "input": "debug"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "genomes"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "processors"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "skip_plots"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a set yielding multiple representatives, and request a further pass over the winners. The three-assembly fixture includes two similar assemblies and one unrelated artificial assembly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "tertiary"
                  },
                  {
                    "ref": {
                      "input": "genomes"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      },
                      {
                        "class": "File",
                        "location": "c.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "genomeInfo"
                    },
                    "value": {
                      "class": "File",
                      "location": "quality-three.csv"
                    }
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "run_tertiary_clustering"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "skip_plots"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tertiary",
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
                            "input": "genomes"
                          }
                        },
                        {
                          "op": "count",
                          "ref": {
                            "input": "genomes"
                          },
                          "min": 1
                        }
                      ]
                    },
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "run_tertiary_clustering"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "resume",
            "label": "Resume a populated work directory",
            "doc": "Provide a writable working copy with data_tables/Bdb.csv and access to the original FASTA paths stored in it. Omit the genome list. The example requires a pre-populated directory named resume-work in the caller's working directory. A new isolated CWL job must arrange that prerequisite. Debug mode can read previously stored cluster tables. Inspect the log before reusing results with different settings.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "work_directory"
              },
              {
                "input": "processors"
              },
              {
                "input": "debug"
              },
              {
                "input": "genomes"
              },
              {
                "input": "length"
              },
              {
                "input": "completeness"
              },
              {
                "input": "contamination"
              },
              {
                "input": "ignoreGenomeQuality"
              },
              {
                "input": "genomeInfo"
              },
              {
                "input": "checkM_method"
              },
              {
                "input": "set_recursion"
              },
              {
                "input": "checkm_group_size"
              },
              {
                "input": "S_algorithm"
              },
              {
                "input": "primary_algorithm"
              },
              {
                "input": "no_reuse_primary_comparisons"
              },
              {
                "input": "primary_skani_min_af"
              },
              {
                "input": "primary_skani_min_af_both"
              },
              {
                "input": "MASH_sketch"
              },
              {
                "input": "SkipMash"
              },
              {
                "input": "SkipSecondary"
              },
              {
                "input": "skani_extra"
              },
              {
                "input": "n_PRESET"
              },
              {
                "input": "P_ani"
              },
              {
                "input": "S_ani"
              },
              {
                "input": "cov_thresh"
              },
              {
                "input": "coverage_method"
              },
              {
                "input": "clusterAlg"
              },
              {
                "input": "primary_clusterAlg"
              },
              {
                "input": "classic_primary_clustering"
              },
              {
                "input": "multiround_primary_clustering"
              },
              {
                "input": "primary_chunksize"
              },
              {
                "input": "greedy_secondary_clustering"
              },
              {
                "input": "run_tertiary_clustering"
              },
              {
                "input": "completeness_weight"
              },
              {
                "input": "contamination_weight"
              },
              {
                "input": "strain_heterogeneity_weight"
              },
              {
                "input": "N50_weight"
              },
              {
                "input": "size_weight"
              },
              {
                "input": "centrality_weight"
              },
              {
                "input": "extra_weight_table"
              },
              {
                "input": "gen_warnings"
              },
              {
                "input": "warn_dist"
              },
              {
                "input": "warn_sim"
              },
              {
                "input": "warn_aln"
              },
              {
                "input": "skip_plots"
              }
            ],
            "common": [
              {
                "input": "work_directory"
              },
              {
                "input": "processors"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Provide a writable working copy with data_tables/Bdb.csv and access to the original FASTA paths stored in it. Omit the genome list. The example requires a pre-populated directory named resume-work in the caller's working directory. A new isolated CWL job must arrange that prerequisite. Debug mode can read previously stored cluster tables. Inspect the log before reusing results with different settings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "work_directory"
                    },
                    "value": "resume-work"
                  },
                  {
                    "ref": {
                      "input": "processors"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-resume",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "genomes"
                        }
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "genomes"
                      },
                      "min": 0,
                      "max": 0
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "workspace",
              "assignments",
              "pairs",
              "figures",
              "warnings",
              "scores"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Program messages may appear on stdout. Read numeric results in the named work directory.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "workspace",
            "label": "Writable work directory",
            "doc": "Read data_tables/ for results and log/logger.log for diagnostics. Pass a fresh directory for new data. A resumed work directory can replace old files.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "assignments",
            "label": "Genome inventory and clusters",
            "doc": "Read Bdb.csv and Cdb.csv for all retained assemblies, including singletons absent from Mdb.csv. Cdb.csv gives primary and secondary membership. With secondary clustering skipped, comparison_algorithm can read MASH even when primary clustering ran skani. Check log/logger.log and the alignment_coverage column of Mdb.csv for this run. Linkage thresholds can be stored as 1 minus similarity.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "pairs",
            "label": "Pairwise comparison tables",
            "doc": "In the default skani path Mdb.csv lists sparse directed primary pairs, including similarity and alignment_coverage for genome1. An unreported pair or input can be absent. For secondary results read Ndb.csv, reference, querry, ani and alignment_coverage. These values are fractions. A skipped stage can leave a header-only Blank table.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ]
          },
          {
            "key": "figures",
            "label": "Clustering figures",
            "doc": "Inspect figures/ for available PDF plots. Some algorithms, small data sets or skipped stages omit individual plots. Some plots retain legacy MASH labels even during skani runs. Use the command, log and tables to identify the method.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ],
            "when": {
              "op": "not",
              "arg": {
                "op": "emitted",
                "ref": {
                  "input": "skip_plots"
                }
              }
            }
          },
          {
            "key": "warnings",
            "label": "Cluster warning report",
            "doc": "Read log/warnings.txt. A completed report may be empty or consist of a newline. It contains cluster diagnostics.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
            ],
            "when": {
              "op": "emitted",
              "ref": {
                "input": "gen_warnings"
              }
            }
          },
          {
            "key": "scores",
            "label": "Scores and representatives",
            "doc": "Sdb.csv gives all scores. Wdb.csv identifies the chosen genome and score per cluster. Join these to genomeInformation.csv by genome to inspect the actual quality and centrality used. When a complete quality table was supplied, this release populates Widb.csv from genomeInfo and reports completeness and contamination for winners. Quality-bypass runs can show NA. Read the winning FASTAs in dereplicated_genomes/.",
            "kind": "file",
            "quantity": "one-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/dereplicate-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_workflows.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/controller.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/compare_utils.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_cluster/external.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_evaluate.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_filter.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep/d_choose.py"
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
      "id": "#stb-map",
      "class": "CommandLineTool",
      "label": "Create a scaffold-to-bin map",
      "doc": "This form uses parse_stb.py in reverse mode to write a mapping.",
      "baseCommand": [
        "taf-drep",
        "parse_stb.py"
      ],
      "inputs": [
        {
          "id": "stb",
          "label": "Scaffold-to-bin mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--stb",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign scaffold IDs from the input FASTA to bin names during extraction.\nValue: A tab-separated table with scaffold ID and bin name in the first two columns. Lines beginning with # or scaffold_name are skipped.\nIf omitted: Extraction needs a mapping. Reverse conversion reads bin names from the FASTA filenames and ignores this table.\nConditions: Unmapped FASTA records are skipped. Repeated keys in the mapping keep their last assignment. Use plain bin names suitable for output filenames.\nExample: map.tsv assigns s1 to bin A and s2 to bin B.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stb",
            "short": "-s"
          }
        },
        {
          "id": "fasta",
          "label": "FASTA inputs",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--fasta",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read sequence records for bin extraction or read named assembly files to create a mapping.\nValue: One FASTA in extraction mode. In reverse mode give one or more FASTAs in order, or one uncompressed text file listing accessible paths. A .gz FASTA suffix selects gzip reading.\nIf omitted: A usable invocation requires input files.\nConditions: This release splits the stripped header at the first literal space. A tab inside the identifier can introduce a third column in a generated map. In reverse mode later occurrences of the same ID replace earlier assignments. A manifest does not stage its referenced FASTAs.\nExample: Use [joined.fa] for extraction or [one.fa, two.fa] to write the mapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-f"
          }
        },
        {
          "id": "output",
          "label": "Mapping file or extraction prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the generated mapping table or supply the prefix for per-bin FASTA files.\nValue: For reverse mode use a writable filename. For extraction use a nonempty basename prefix, or an existing directory ending in a slash.\nIf omitted: The package supplies an empty string. Extraction indexes its final character and errors, and reverse mode cannot open the empty filename.\nConditions: Reverse mode replaces the table. Extraction appends each matching record to <prefix>_<bin>.fa or to <directory>/<bin>.fa. Reusing a prefix can duplicate records.\nExample: Use bins.stb for the table, or split for files such as split_A.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "reverse",
          "label": "Write a scaffold-to-bin table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--reverse"
          },
          "doc": "Purpose: Infer each scaffold's bin from its input FASTA basename and write the mapping.\nValue: Enable the switch without a value.\nIf omitted: Extract per-bin FASTAs from one assembly and a supplied mapping.\nConditions: The map has two tab-separated columns and no header. Compressed FASTA basenames keep their .gz suffix in the bin field.\nExample: Enable --reverse with the per-bin input files and a new table filename.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reverse"
          },
          "taffish:nativeDefault": {
            "doc": "Extract per-bin FASTAs from one assembly and a supplied mapping."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A path-list notice or input-count diagnostic can appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "mapping",
          "type": "File",
          "label": "Scaffold-to-bin mapping",
          "doc": "The named tab-delimited, headerless output table.",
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
          "doc": "A path-list notice or input-count diagnostic can appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read back scaffold-to-bin tables generated from FASTAs and a manifest."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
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
            "key": "group-1",
            "label": "Options",
            "inputs": [
              {
                "input": "stb"
              },
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "reverse"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-output",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "A successful run requires a nonempty mapping filename or prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "assemblies",
            "label": "Generate a map from bin FASTAs",
            "doc": "Give the input assembly files and a table name. Each scaffold maps to the basename of its file.",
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
                "input": "output"
              },
              {
                "input": "reverse"
              },
              {
                "input": "stb"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "reverse"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the input assembly files and a table name. Each scaffold maps to the basename of its file.",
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
                    "value": [
                      {
                        "class": "File",
                        "location": "one.fa"
                      },
                      {
                        "class": "File",
                        "location": "two.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bins.stb"
                  },
                  {
                    "ref": {
                      "input": "reverse"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-assemblies",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "reverse"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fasta"
                      },
                      "min": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mapping-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "manifest",
            "label": "Generate a map from a path list",
            "doc": "Give one plain-text list of readable FASTA paths. The caller must expose each listed file to the process.",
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
                "input": "output"
              },
              {
                "input": "reverse"
              },
              {
                "input": "stb"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "reverse"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give one plain-text list of readable FASTA paths. The caller must expose each listed file to the process.",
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
                    "value": [
                      {
                        "class": "File",
                        "location": "small.list"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "bins.stb"
                  },
                  {
                    "ref": {
                      "input": "reverse"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-manifest",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "emitted",
                      "ref": {
                        "input": "reverse"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fasta"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "mapping-table"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A path-list notice or input-count diagnostic can appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "mapping-table",
            "label": "Mapping table",
            "doc": "The two columns are scaffold ID and input FASTA basename. The command replaces the named table.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
      "id": "#stb-split",
      "class": "CommandLineTool",
      "label": "Extract FASTAs by bin",
      "doc": "This form uses the normal mode of parse_stb.py to append matching records to per-bin files.",
      "baseCommand": [
        "taf-drep",
        "parse_stb.py"
      ],
      "inputs": [
        {
          "id": "stb",
          "label": "Scaffold-to-bin mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--stb",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Assign scaffold IDs from the input FASTA to bin names during extraction.\nValue: A tab-separated table with scaffold ID and bin name in the first two columns. Lines beginning with # or scaffold_name are skipped.\nIf omitted: Extraction needs a mapping. Reverse conversion reads bin names from the FASTA filenames and ignores this table.\nConditions: Unmapped FASTA records are skipped. Repeated keys in the mapping keep their last assignment. Use plain bin names suitable for output filenames.\nExample: map.tsv assigns s1 to bin A and s2 to bin B.",
          "taffish:cli": {
            "origin": "local",
            "long": "--stb",
            "short": "-s"
          }
        },
        {
          "id": "fasta",
          "label": "FASTA inputs",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--fasta",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read sequence records for bin extraction or read named assembly files to create a mapping.\nValue: One FASTA in extraction mode. In reverse mode give one or more FASTAs in order, or one uncompressed text file listing accessible paths. A .gz FASTA suffix selects gzip reading.\nIf omitted: A usable invocation requires input files.\nConditions: This release splits the stripped header at the first literal space. A tab inside the identifier can introduce a third column in a generated map. In reverse mode later occurrences of the same ID replace earlier assignments. A manifest does not stage its referenced FASTAs.\nExample: Use [joined.fa] for extraction or [one.fa, two.fa] to write the mapping.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta",
            "short": "-f"
          }
        },
        {
          "id": "output",
          "label": "Mapping file or extraction prefix",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--output",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Name the generated mapping table or supply the prefix for per-bin FASTA files.\nValue: For reverse mode use a writable filename. For extraction use a nonempty basename prefix, or an existing directory ending in a slash.\nIf omitted: The package supplies an empty string. Extraction indexes its final character and errors, and reverse mode cannot open the empty filename.\nConditions: Reverse mode replaces the table. Extraction appends each matching record to <prefix>_<bin>.fa or to <directory>/<bin>.fa. Reusing a prefix can duplicate records.\nExample: Use bins.stb for the table, or split for files such as split_A.fa.",
          "taffish:cli": {
            "origin": "local",
            "long": "--output",
            "short": "-o"
          }
        },
        {
          "id": "reverse",
          "label": "Write a scaffold-to-bin table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--reverse"
          },
          "doc": "Purpose: Infer each scaffold's bin from its input FASTA basename and write the mapping.\nValue: Enable the switch without a value.\nIf omitted: Extract per-bin FASTAs from one assembly and a supplied mapping.\nConditions: The map has two tab-separated columns and no header. Compressed FASTA basenames keep their .gz suffix in the bin field.\nExample: Enable --reverse with the per-bin input files and a new table filename.",
          "taffish:cli": {
            "origin": "local",
            "long": "--reverse"
          },
          "taffish:nativeDefault": {
            "doc": "Extract per-bin FASTAs from one assembly and a supplied mapping."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "A path-list notice or input-count diagnostic can appear on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "bin_fastas",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Bin FASTAs",
          "doc": "Matching .fa files in the current directory or a single subdirectory.",
          "outputBinding": {
            "glob": [
              "*.fa",
              "*/*.fa"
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
          "doc": "A path-list notice or input-count diagnostic can appear on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Deeper and external bin destinations are described for the native CLI. The CWL glob collects .fa files in the job directory and one level below it."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Read back both FASTAs and verified append behavior on a second run."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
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
            "key": "group-1",
            "label": "Options",
            "inputs": [
              {
                "input": "stb"
              },
              {
                "input": "fasta"
              },
              {
                "input": "output"
              },
              {
                "input": "reverse"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "nonempty-output",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "output"
              },
              "value": ""
            },
            "doc": "A successful run requires a nonempty mapping filename or prefix.",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "extract",
            "label": "Extract one assembly by scaffold assignments",
            "doc": "Supply exactly one assembly, a mapping and a nonempty output prefix. The example creates split_A.fa and split_B.fa from the matching records.",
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
                "input": "stb"
              },
              {
                "input": "output"
              },
              {
                "input": "reverse"
              }
            ],
            "common": [
              {
                "input": "fasta"
              },
              {
                "input": "stb"
              },
              {
                "input": "output"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply exactly one assembly, a mapping and a nonempty output prefix. The example creates split_A.fa and split_B.fa from the matching records.",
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
                    "value": [
                      {
                        "class": "File",
                        "location": "joined.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "stb"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "output"
                    },
                    "value": "split"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-extract",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "emitted",
                        "ref": {
                          "input": "reverse"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fasta"
                      },
                      "min": 1,
                      "max": 1
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stb"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "bins"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "A path-list notice or input-count diagnostic can appear on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "bins",
            "label": "Per-bin FASTA files",
            "doc": "An unmapped scaffold produces no file. Matching records are appended, so a second run in the same directory can duplicate records.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/stb-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/parse_stb.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
      "id": "#scaffold",
      "class": "CommandLineTool",
      "label": "Compare scaffolds within or across FASTAs",
      "doc": "This release drops the first sequence line of each FASTA record when computing scaffold length. Single-line records can yield division by zero. Wrapped records can give incorrect coverage. The package directs users away from scaffold analysis with this helper. These forms document the callable diagnostic behavior.",
      "baseCommand": [
        "taf-drep",
        "ScaffoldLevel_dRep.py"
      ],
      "inputs": [
        {
          "id": "fasta_files",
          "label": "Ordered scaffold sets",
          "type": [
            "null",
            {
              "type": "array",
              "items": "File"
            }
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--fasta_files",
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Supply FASTA files in the priority order used to retain similar scaffolds.\nValue: One or more FASTAs as separate items. Put the preferred set first. One input selects self-comparison.\nIf omitted: A usable analysis needs at least one FASTA.\nConditions: A single input enables IgnoreSameScaffolds internally. The length function drops the first sequence line of each record. Single-line and wrapped FASTAs can yield a zero or incorrect length.\nExample: Use [a.fa, b.fa] to give a.fa priority, or [a.fa] to compare within that file.",
          "taffish:cli": {
            "origin": "local",
            "long": "--fasta_files",
            "short": "-f"
          }
        },
        {
          "id": "outdir",
          "label": "Scaffold result directory",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Create the directory for comparisons, retained scaffold sequences and removal records.\nValue: A writable directory name with an existing parent. Use a fresh relative directory for CWL.\nIf omitted: A usable analysis requires an output directory.\nConditions: The helper can create the directory and comparisons/ before failing. Check the process status and the final FASTA and CSV files.\nExample: scaffold-results is a fresh output directory.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir",
            "short": "-o"
          }
        },
        {
          "id": "minCov",
          "label": "Minimum scaffold coverage",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--minCov"
          },
          "doc": "Purpose: Require enough of the evaluated reference scaffold to align before considering it redundant.\nValue: A fraction of reference scaffold length covered by the summarized alignment.\nIf omitted: Use 0.5.\nConditions: The coverage and identity criteria both have to pass. Equality counts for both. The length bug can cause division by zero or coverage greater than one. The package documents this helper as unsuitable for scaffold analysis.\nExample: 0.8 requests at least 80 percent coverage.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minCov",
            "short": "-c"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.5."
          }
        },
        {
          "id": "minANI",
          "label": "Minimum scaffold identity",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--minANI"
          },
          "doc": "Purpose: Set the minimum identity of a scaffold alignment for removal.\nValue: An identity fraction calculated from aligned reference length and total errors.\nIf omitted: Use 0.95.\nConditions: The release help labels this setting as coverage in the option table. The implementation tests it against the ani column after checking minCov.\nExample: 0.98 requests at least 98 percent identity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--minANI",
            "short": "-a"
          },
          "taffish:nativeDefault": {
            "doc": "Use 0.95."
          }
        },
        {
          "id": "max_len",
          "label": "Maximum chunk size",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--max_len"
          },
          "doc": "Purpose: Split long FASTA inputs into chunks for pairwise processing.\nValue: A positive target size in base pairs.\nIf omitted: Use 1000000000 bp.\nConditions: Splitting is by scaffold records. A single long record can exceed the nominal chunk size. Smaller chunks can increase the number of comparisons.\nExample: 100000 keeps the small example assemblies below the splitting threshold.",
          "taffish:cli": {
            "origin": "local",
            "long": "--max_len",
            "short": "-m"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1000000000 bp."
          }
        },
        {
          "id": "IgnoreSameScaffolds",
          "label": "Ignore identical scaffold names",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--IgnoreSameScaffolds"
          },
          "doc": "Purpose: Exclude pairs whose query and reference scaffold identifiers match when deciding removals.\nValue: Enable the switch without a value.\nIf omitted: For multiple input files, matching names are eligible for comparison. A single-file run forces this switch on.\nConditions: The name check is in addition to the coverage and identity tests.\nExample: Enable for ordered input sets when matching names should be excluded.",
          "taffish:cli": {
            "origin": "local",
            "long": "--IgnoreSameScaffolds"
          },
          "taffish:nativeDefault": {
            "doc": "For multiple input files, matching names are eligible for comparison. A single-file run forces this switch on."
          }
        },
        {
          "id": "processes",
          "label": "Scaffold comparison threads",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--processes"
          },
          "doc": "Purpose: Request a worker count on the scaffold helper.\nValue: A positive integer number of processors.\nIf omitted: The helper requests 6.\nConditions: This version checks nucmer help for thread support. MUMmer 3 runs single-threaded. The independent scaffold-length bug still affects the calculated coverage.\nExample: 1 requests one worker for the documented diagnostic.",
          "taffish:cli": {
            "origin": "local",
            "long": "--processes",
            "short": "-p"
          },
          "taffish:nativeDefault": {
            "doc": "The helper requests 6."
          }
        },
        {
          "id": "debug",
          "label": "Scaffold debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--debug"
          },
          "doc": "Purpose: Request the scaffold helper's advertised debug mode.\nValue: Enable the switch without a value.\nIf omitted: The parser sets debug to false.\nConditions: The implementation consults a different keyword named verbose. The public --debug option does not turn those messages on in this release.\nExample: Enable --debug to reproduce the packaged flag in the two-file check.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug",
            "short": "-d"
          },
          "taffish:nativeDefault": {
            "doc": "The parser sets debug to false."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read progress and the final report when available.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "scaffold_directory",
          "type": "Directory",
          "label": "Scaffold working directory",
          "doc": "Working directory, which can contain only partial comparisons following a native error.",
          "outputBinding": {
            "glob": "$(inputs.outdir)"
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
          "doc": "Read progress and the final report when available."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json"
        },
        {
          "kind": "execution",
          "result": "fail",
          "scope": [
            "Both modes stopped with zero division on single-line artificial records. The released helper also undercounts wrapped and compressed records."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json",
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
            "key": "group-1",
            "label": "Options",
            "inputs": [
              {
                "input": "fasta_files"
              },
              {
                "input": "outdir"
              },
              {
                "input": "minCov"
              },
              {
                "input": "minANI"
              },
              {
                "input": "max_len"
              },
              {
                "input": "IgnoreSameScaffolds"
              },
              {
                "input": "processes"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "ordered",
            "label": "Compare two or more ordered FASTAs",
            "doc": "Give the ordered input and a writable directory. This describes the actual packaged call. The tested ARM64 build stopped before the final products.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "fasta_files"
              },
              {
                "input": "processes"
              },
              {
                "input": "minCov"
              },
              {
                "input": "minANI"
              },
              {
                "input": "max_len"
              },
              {
                "input": "IgnoreSameScaffolds"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "outdir"
              },
              {
                "input": "fasta_files"
              },
              {
                "input": "processes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the ordered input and a writable directory. This describes the actual packaged call. The tested ARM64 build stopped before the final products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "scaffold-results"
                  },
                  {
                    "ref": {
                      "input": "fasta_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "thresholds",
                "doc": "Pass explicit scaffold thresholds and a one-worker request. The single-line test records still produce a zero length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "scaffold-checked"
                  },
                  {
                    "ref": {
                      "input": "fasta_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      },
                      {
                        "class": "File",
                        "location": "b.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "minCov"
                    },
                    "value": 0.8
                  },
                  {
                    "ref": {
                      "input": "minANI"
                    },
                    "value": 0.98
                  },
                  {
                    "ref": {
                      "input": "max_len"
                    },
                    "value": 100000
                  },
                  {
                    "ref": {
                      "input": "IgnoreSameScaffolds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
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
                "key": "select-ordered",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fasta_files"
                      },
                      "min": 2
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "scaffold-output"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "self",
            "label": "Compare scaffolds within one FASTA",
            "doc": "Give the ordered input and a writable directory. This describes the actual packaged call. The tested ARM64 build stopped before the final products.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "outdir"
              },
              {
                "input": "fasta_files"
              },
              {
                "input": "processes"
              },
              {
                "input": "minCov"
              },
              {
                "input": "minANI"
              },
              {
                "input": "max_len"
              },
              {
                "input": "IgnoreSameScaffolds"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "outdir"
              },
              {
                "input": "fasta_files"
              },
              {
                "input": "processes"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give the ordered input and a writable directory. This describes the actual packaged call. The tested ARM64 build stopped before the final products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "scaffold-results"
                  },
                  {
                    "ref": {
                      "input": "fasta_files"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "a.fa"
                      }
                    ]
                  },
                  {
                    "ref": {
                      "input": "processes"
                    },
                    "value": 1
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-self",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "fasta_files"
                      }
                    },
                    {
                      "op": "count",
                      "ref": {
                        "input": "fasta_files"
                      },
                      "min": 1,
                      "max": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "scaffold-output"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read progress and the final report when available.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "scaffold-output",
            "label": "Final sequences and removal records",
            "doc": "The source writes dereplicated_scaffolds.fasta, DereplicationInfo.csv and a comparisons/ directory on success. Single-input mode also writes Scaffold_ANI_values.csv. Neither tested ARM64 run produced the final FASTA.",
            "kind": "directory",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/scaffold-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/upstream/drep-4.0.3.data/scripts/ScaffoldLevel_dRep.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
      "id": "#package-check",
      "class": "CommandLineTool",
      "label": "Run the package's own checks",
      "doc": "Run a named check shipped by the TAFFISH dRep package. Each check uses its own temporary directory and artificial data, reports a status on stdout, and discards its internal work directory.",
      "baseCommand": [
        "taf-drep",
        "drep-smoke"
      ],
      "inputs": [
        {
          "id": "mode",
          "label": "Package check",
          "type": {
            "type": "enum",
            "symbols": [
              "animf",
              "anin",
              "bypass",
              "checkm1-table",
              "checkm2-table",
              "default",
              "dependencies",
              "fastani",
              "helpers",
              "identity",
              "interface",
              "known-defect",
              "missing-quality",
              "plasmid",
              "quality-csv"
            ]
          },
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1
          },
          "doc": "Purpose: Choose one of the reproducible diagnostics distributed with this packaging release.\nValue: identity checks source and versions. interface reads help. dependencies checks program availability. The comparison, quality and helper modes test named results with synthetic fixtures.\nIf omitted: The package checker requires exactly one mode.\nConditions: missing-quality verifies the error from a partial quality table. known-defect succeeds as a diagnostic only when it reproduces the documented scientific defect.\nExample: identity checks the installed package and its recorded upstream files."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the final PASS or EXPECTED_UPSTREAM_FAILURE marker and the preceding native diagnostics.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Standard error",
          "doc": "Native warnings, errors or progress.",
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
          "doc": "Read the final PASS or EXPECTED_UPSTREAM_FAILURE marker and the preceding native diagnostics."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files."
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
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "The fixed package check reproduced the documented wrong lengths and failing native call."
          ],
          "evidence": "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-01/work/cases/scaffold-known-defect/stdout",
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
                "input": "mode"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "installation",
            "label": "Inspect installation, help or dependencies",
            "doc": "Compare the installed files and versions with their release record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare the installed files and versions with their release record.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "identity"
                  }
                ]
              },
              {
                "key": "interface",
                "doc": "Read the installed commands' help.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "interface"
                  }
                ]
              },
              {
                "key": "dependencies",
                "doc": "Look for the bundled runtime dependencies.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "dependencies"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-installation",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "identity"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "interface"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "dependencies"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "fixtures",
            "label": "Exercise a packaged artificial fixture",
            "doc": "Check sparse skani group assignments and plots.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Check sparse skani group assignments and plots.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "default"
                  }
                ]
              },
              {
                "key": "animf",
                "doc": "Run filtered nucmer comparisons.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "animf"
                  }
                ]
              },
              {
                "key": "anin",
                "doc": "Run unfiltered nucmer comparisons.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "anin"
                  }
                ]
              },
              {
                "key": "fastani",
                "doc": "Run the supported fastANI comparison.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "fastani"
                  }
                ]
              },
              {
                "key": "quality-csv",
                "doc": "Read the native quality CSV format.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "quality-csv"
                  }
                ]
              },
              {
                "key": "checkm1-table",
                "doc": "Read a raw CheckM1 report as input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "checkm1-table"
                  }
                ]
              },
              {
                "key": "checkm2-table",
                "doc": "Read a raw CheckM2 report as input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "checkm2-table"
                  }
                ]
              },
              {
                "key": "bypass",
                "doc": "Skip genome quality and verify the resulting tables.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "bypass"
                  }
                ]
              },
              {
                "key": "helpers",
                "doc": "Verify the mapping helper.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "helpers"
                  }
                ]
              },
              {
                "key": "plasmid",
                "doc": "Check the effect of both-direction coverage on two artificial strings of unequal length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "plasmid"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fixtures",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "default"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "animf"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "anin"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "fastani"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "quality-csv"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "checkm1-table"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "checkm2-table"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "bypass"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "helpers"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "plasmid"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "defects",
            "label": "Reproduce a documented release limitation",
            "doc": "Verify the missing-CheckM diagnostic and missing winner table after partial quality input.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "mode"
              }
            ],
            "common": [
              {
                "input": "mode"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Verify the missing-CheckM diagnostic and missing winner table after partial quality input.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "missing-quality"
                  }
                ]
              },
              {
                "key": "known-defect",
                "doc": "Verify the single-line and wrapped scaffold lengths, incorrect coverage and the resulting native error.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "mode"
                    },
                    "value": "known-defect"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-defects",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "missing-quality"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "mode"
                      },
                      "value": "known-defect"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
                  "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "check-result"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the final PASS or EXPECTED_UPSTREAM_FAILURE marker and the preceding native diagnostics.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read progress, warnings and errors from capture.stderr together with the exit status and result files.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
            ]
          },
          {
            "key": "check-result",
            "label": "Package check report",
            "doc": "Read the last line and the diagnostic output. Successful reproductions of known upstream errors can return zero from this checker.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/source/package/docker/drep-smoke.py",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/package-check-help/stdout",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/runtime-01/work/parsers.json",
              "../../../../../../logs/bio/tools/drep/4.0.3-r1/rev-1/native-audit-01/result.json"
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
    }
  ]
}
