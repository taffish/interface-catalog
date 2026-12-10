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
  "taffish:entryBasis": "Five release-owned commands were identified in the fixed package and its Bioconda file inventory. The forms cover package queries, native command help, a dependency check, reuse of existing annotations and base-level comparison. De novo library discovery, candidate filtering and multi-genome library construction have help-only coverage.",
  "taffish:app": {
    "repository": "https://github.com/taffish/edta",
    "name": "edta",
    "version": "2.3.0-r2",
    "command": "taf-edta"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose an EDTA task",
      "doc": "Read the tagged package help. Choose existing annotations to produce a report and mask, or compare two existing annotation tables to calculate base-level accuracy.",
      "baseCommand": [
        "taf-edta",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Package usage text.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Wrapper diagnostics.",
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
          "doc": "Package usage text."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#compile-default",
            "#help-edta",
            "#dependencies",
            "#help-raw",
            "#help-filter",
            "#help-compare",
            "#help-pan",
            "#compare",
            "#annotate-existing"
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
            "label": "Choose an EDTA task",
            "doc": "Read the tagged package help. Choose existing annotations to produce a report and mask, or compare two existing annotation tables to calculate base-level accuracy.",
            "kind": "navigation",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the tagged package help. Choose existing annotations to produce a report and mask, or compare two existing annotation tables to calculate base-level accuracy.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Package usage text.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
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
      "doc": "Read the package identity, complete packaging version and repository without loading a genome.",
      "baseCommand": [
        "taf-edta",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The packaging version is 2.3.0-r2.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Wrapper diagnostics.",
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
          "doc": "The packaging version is 2.3.0-r2."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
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
            "label": "Read the packaging version",
            "doc": "Read the package identity, complete packaging version and repository without loading a genome.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the package identity, complete packaging version and repository without loading a genome.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The packaging version is 2.3.0-r2.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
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
      "doc": "Read the generated shell command. This release requests linux/amd64 explicitly from Docker and Podman and uses EDTA.pl as its default command. With normal invocation a leading -- is consumed by the package wrapper.",
      "baseCommand": [
        "taf-edta",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Compiled backend command.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Wrapper diagnostics.",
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
          "doc": "Compiled backend command."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Wrapper diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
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
            "doc": "Read the generated shell command. This release requests linux/amd64 explicitly from Docker and Podman and uses EDTA.pl as its default command. With normal invocation a leading -- is consumed by the package wrapper.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the generated shell command. This release requests linux/amd64 explicitly from Docker and Podman and uses EDTA.pl as its default command. With normal invocation a leading -- is consumed by the package wrapper.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/src/main.taf"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Compiled backend command.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/src/main.taf"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Wrapper diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/package/src/main.taf"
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
      "id": "#help-edta",
      "class": "CommandLineTool",
      "label": "Read the main EDTA help",
      "doc": "Read the native main program's release options without starting an annotation. A normal taf-edta -- -h passes the same native arguments.",
      "baseCommand": [
        "taf-edta",
        "EDTA.pl",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Main EDTA usage on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "No diagnostic on the tested release.",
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
          "doc": "Main EDTA usage on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No diagnostic on the tested release."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
            "label": "Read the main EDTA help",
            "doc": "Read the native main program's release options without starting an annotation. A normal taf-edta -- -h passes the same native arguments.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the native main program's release options without starting an annotation. A normal taf-edta -- -h passes the same native arguments.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Main EDTA usage on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No diagnostic on the tested release.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/host-01/result.json"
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
      "label": "Check installed dependencies",
      "doc": "Ask the main driver to check its installed programs and exit before reading a genome. The check returned All passed! in the fixed AMD64 image.",
      "baseCommand": [
        "taf-edta",
        "EDTA.pl",
        "--check_dependencies"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Look for All passed! below Dependency checking.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect any missing-tool diagnostics.",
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
          "doc": "Look for All passed! below Dependency checking."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect any missing-tool diagnostics."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/dependencies/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/dependencies/observation.json"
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
            "label": "Check installed dependencies",
            "doc": "Ask the main driver to check its installed programs and exit before reading a genome. The check returned All passed! in the fixed AMD64 image.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Ask the main driver to check its installed programs and exit before reading a genome. The check returned All passed! in the fixed AMD64 image.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/dependencies/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Look for All passed! below Dependency checking.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/dependencies/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect any missing-tool diagnostics.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/dependencies/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt"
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
      "id": "#help-raw",
      "class": "CommandLineTool",
      "label": "Read the raw-stage help",
      "doc": "Read the release's raw-stage usage. This form exposes the native help query.",
      "baseCommand": [
        "taf-edta",
        "EDTA_raw.pl",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Raw-stage usage on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "No diagnostic on the tested release.",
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
          "doc": "Raw-stage usage on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "No diagnostic on the tested release."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_raw-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
            "label": "Read the raw-stage help",
            "doc": "Read the release's raw-stage usage. This form exposes the native help query.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the release's raw-stage usage. This form exposes the native help query.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_raw-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Raw-stage usage on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_raw-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "No diagnostic on the tested release.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_raw-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
      "id": "#help-filter",
      "class": "CommandLineTool",
      "label": "Read the filtering-stage help",
      "doc": "Run the packaged EDTA_processK.pl help. Its usage line names EDTA_processF.pl. The actual release command here is EDTA_processK.pl. The native help exits 255, which a reference CWL run reports as a failed command.",
      "baseCommand": [
        "taf-edta",
        "EDTA_processK.pl",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the filtering-stage usage on stderr, including when the runner reports the nonzero exit.",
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
          "doc": "The native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the filtering-stage usage on stderr, including when the runner reports the nonzero exit."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_processK-help/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
            "label": "Read the filtering-stage help",
            "doc": "Run the packaged EDTA_processK.pl help. Its usage line names EDTA_processF.pl. The actual release command here is EDTA_processK.pl. The native help exits 255, which a reference CWL run reports as a failed command.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the packaged EDTA_processK.pl help. Its usage line names EDTA_processF.pl. The actual release command here is EDTA_processK.pl. The native help exits 255, which a reference CWL run reports as a failed command.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_processK-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_processK-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the filtering-stage usage on stderr, including when the runner reports the nonzero exit.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/EDTA_processK-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
      "id": "#help-compare",
      "class": "CommandLineTool",
      "label": "Read annotation-comparison help",
      "doc": "Read the interval-comparison usage, or choose the comparison form to produce a metrics report. On this release the help path exits 2 and prints the same usage as a missing input.",
      "baseCommand": [
        "taf-edta",
        "lib-test.pl",
        "-h"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read comparison usage on stderr. A reference CWL execution treats the nonzero exit as failure.",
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
          "doc": "The native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read comparison usage on stderr. A reference CWL execution treats the nonzero exit as failure."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
            "label": "Read annotation-comparison help",
            "doc": "Read the interval-comparison usage, or choose the comparison form to produce a metrics report. On this release the help path exits 2 and prints the same usage as a missing input.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the interval-comparison usage, or choose the comparison form to produce a metrics report. On this release the help path exits 2 and prints the same usage as a missing input.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read comparison usage on stderr. A reference CWL execution treats the nonzero exit as failure.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl"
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
      "id": "#help-pan",
      "class": "CommandLineTool",
      "label": "Read the panEDTA help",
      "doc": "With no arguments, the fixed panEDTA launcher displays its usage on stdout and exits 1. A reference CWL run treats that exit as a failed command.",
      "baseCommand": [
        "taf-edta",
        "panEDTA.sh"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Pan-genome program usage on stdout.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect runner diagnostics for its exit status.",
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
          "doc": "Pan-genome program usage on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect runner diagnostics for its exit status."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/panEDTA-help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Observed both streams and the release exit status for this query."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
            "label": "Read the panEDTA help",
            "doc": "With no arguments, the fixed panEDTA launcher displays its usage on stdout and exits 1. A reference CWL run treats that exit as a failed command.",
            "kind": "query",
            "level": "basic",
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "context": {
              "stdin": "unused",
              "doc": "No dataset or standard input is needed."
            },
            "examples": [
              {
                "key": "minimal",
                "doc": "With no arguments, the fixed panEDTA launcher displays its usage on stdout and exits 1. A reference CWL run treats that exit as a failed command.",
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
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/panEDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Pan-genome program usage on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/panEDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect runner diagnostics for its exit status.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/panEDTA-help/stdout",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/result.json"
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
      "label": "Compare existing annotations",
      "doc": "Compare two existing RepeatMasker .out tables on the same reference assembly. Counts are in bases. File order controls how hits are classified. Use distinct plain basenames and an isolated writable directory.",
      "baseCommand": [
        "taf-edta",
        "lib-test.pl"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Reference coordinate system",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "-genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide the sequence identifiers and lengths against which both annotation tables are compared.\nValue: Use a nonempty FASTA file for the same assembly as both RepeatMasker tables. Keep three distinct, plain input basenames.\nIf omitted: The program prints usage to standard error and cannot produce a comparison.\nConditions: The script reads the first token of each FASTA header. By default it subtracts N/n counts from each sequence length when making its coordinate ranges.\nExample: genome.fa contains chr1 of length 100 with ten terminal N/n bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-genome"
          }
        },
        {
          "id": "standard",
          "label": "Reference annotation",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "-std",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the existing annotation treated as the reference when counting true positives and false negatives.\nValue: Supply a nonempty RepeatMasker .out text file for the same FASTA as the test annotation. The query name, begin, end and class fields are used.\nIf omitted: The reference annotation is required and the program prints usage without it.\nConditions: Both annotation files must use the same sequence identifiers and coordinate system. Swapping the two files changes which bases count as false positives or false negatives.\nExample: standard.out has three pre-annotated intervals on chr1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-std"
          }
        },
        {
          "id": "testing",
          "label": "Annotation to assess",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 3,
            "prefix": "-tst",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Choose the existing annotation whose calls are compared with the reference.\nValue: Supply a nonempty RepeatMasker .out file. Its basename determines the output report name.\nIf omitted: The test annotation is required and the program prints usage without it.\nConditions: Use a distinct basename from the reference and genome. The script creates basename-derived links in its working directory.\nExample: testing.out is compared with standard.out to produce the final tab-separated metrics row.",
          "taffish:cli": {
            "origin": "local",
            "short": "-tst"
          }
        },
        {
          "id": "category",
          "label": "Comparison category",
          "type": [
            "null",
            {
              "type": "enum",
              "symbols": [
                "Total",
                "Classified",
                "LTR",
                "nonLTR",
                "LINE",
                "SINE",
                "TIR",
                "MITE",
                "Helitron"
              ]
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "-cat"
          },
          "doc": "Purpose: Limit the comparison to annotation rows whose class text matches the selected category.\nValue: Total uses all calls. Classified excludes unknown-like rows. LTR, nonLTR, LINE, SINE, TIR, MITE and Helitron select the corresponding class patterns in the existing labels.\nIf omitted: The native default is total, including unknown annotations.\nConditions: The native parser lowercases the category. The report suffix is lowercase. A category with no matched bases can produce zero denominators.\nExample: MITE on the supplied pair yields ten shared bases, with no false positives unless unknown test annotations are included.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is total, including unknown annotations."
          }
        },
        {
          "id": "include_n",
          "label": "Include ambiguous N bases in the reference length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "-N"
          },
          "doc": "Purpose: Control the total reference span used to count bases outside the annotations.\nValue: Use the integer 1 to include N/n in the length or 0 to subtract their count. This option takes a value.\nIf omitted: The default is 0. N/n counts are subtracted from each sequence length.\nConditions: The implementation adjusts the sequence length and writes a single range per sequence. It does not build a coordinate mask of each N position.\nExample: 1 increased true negatives from 40 to 50 on the fixture with ten trailing N/n bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          },
          "taffish:nativeDefault": {
            "doc": "The default is 0. N/n counts are subtracted from each sequence length."
          }
        },
        {
          "id": "unknown",
          "label": "Include unclassified test calls",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-unknown"
          },
          "doc": "Purpose: Choose whether Unknown and Unspecified test intervals are additionally counted for a selected category.\nValue: Use 1 to include those test intervals or 0 to leave them out of a class-specific comparison.\nIf omitted: The native default is 0.\nConditions: The Classified branch bypasses this addition. Total already includes all calls. In other categories the reference annotation stays fixed.\nExample: Use 1 with MITE on the supplied inputs to add five false-positive bases.",
          "taffish:cli": {
            "origin": "local",
            "short": "-unknown"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is 0."
          }
        },
        {
          "id": "run_id",
          "label": "Filename run identifier",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-rand"
          },
          "doc": "Purpose: Select the identifier used in this run's links, intermediates and comparison report.\nValue: Provide an integer that distinguishes this run within its working directory.\nIf omitted: The release chooses an integer between 0 and 999999 using its random number generator.\nConditions: Use an isolated writable working directory or a fresh identifier to avoid reusing existing files. The report prefix is the test filename followed by .rand and the number.\nExample: 17 yields testing.out.rand17.total.lib.report for the total category. The integer 0 is also accepted.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rand"
          },
          "taffish:nativeDefault": {
            "doc": "The release chooses an integer between 0 and 999999 using its random number generator."
          }
        },
        {
          "id": "threads",
          "label": "Comparison worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-threads"
          },
          "doc": "Purpose: Set the number of workers used for subtracting overlapping coordinate intervals.\nValue: Supply a positive whole number for these forms. The release also accepts -t.\nIf omitted: The native default is four workers.\nConditions: The count affects interval processing. It changed none of the checked comparison values at one or two workers.\nExample: 1 runs the small comparison with one worker.",
          "taffish:cli": {
            "origin": "local",
            "long": "-threads",
            "short": "-t"
          },
          "taffish:nativeDefault": {
            "doc": "The native default is four workers."
          }
        },
        {
          "id": "debug",
          "label": "Keep comparison intermediates",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-debug"
          },
          "doc": "Purpose: Preserve the coordinate ranges and intermediate comparison files for inspection.\nValue: Use 1 to keep generated links and intermediate coverage files or 0 to run the native cleanup.\nIf omitted: The default is 0. The final .lib.report remains after cleanup.\nConditions: An error can leave temporary files even without this setting. Debug artifacts use the same run identifier as the report.\nExample: 1 retained the reference range list and category coverage intermediates in the numbered fixture.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          },
          "taffish:nativeDefault": {
            "doc": "The default is 0. The final .lib.report remains after cleanup."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The numbered comparison completed with empty stdout. Its measurements are in the named report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Invalid categories and missing files can print diagnostics or usage. A failed run may leave temporary links.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "report",
          "type": "File",
          "label": "Base-level comparison report",
          "doc": "Read the final #Metrics header and data row in <test basename>.rand<id>.<category>.lib.report. TP, TN, FP and FN count bases. Sensitivity is TP/(TP+FN), specificity is TN/(TN+FP), precision is TP/(TP+FP), FDR is one minus precision, and F1 is 2TP/(2TP+FP+FN). Accuracy divides correct bases by all four counts. A zero denominator leaves a rate at zero, and FDR is still one minus precision.",
          "outputBinding": {
            "glob": "*.lib.report"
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
          "doc": "The numbered comparison completed with empty stdout. Its measurements are in the named report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Invalid categories and missing files can print diagnostics or usage. A failed run may leave temporary links."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Optional per-run symlinks, coverage ranges and subtraction intermediates remain in the working directory when debugging."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Compared report counts with independent per-base sets across 22 comparison reports and four expected input errors."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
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
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              },
              {
                "input": "include_n"
              },
              {
                "input": "unknown"
              },
              {
                "input": "run_id"
              },
              {
                "input": "threads"
              },
              {
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use at least one worker for the documented forms.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "binary-include-n",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "include_n"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "include_n"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use the documented integer 0 or 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "include_n"
              }
            }
          },
          {
            "key": "binary-unknown",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "unknown"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "unknown"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use the documented integer 0 or 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "unknown"
              }
            }
          },
          {
            "key": "binary-debug",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "debug"
                  },
                  "value": 0
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "debug"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use the documented integer 0 or 1.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "debug"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "overall",
            "label": "Measure agreement across all annotations",
            "doc": "Use the native total category to count any annotated base, including unclassified test calls.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              },
              {
                "input": "include_n"
              },
              {
                "input": "unknown"
              },
              {
                "input": "run_id"
              },
              {
                "input": "threads"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the native total category to count any annotated base, including unclassified test calls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  }
                ]
              },
              {
                "key": "numbered",
                "doc": "Set the run identifier for a predictable filename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "include-n",
                "doc": "Include all reference bases in the denominator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "include_n"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "zero-values",
                "doc": "Supply zero explicitly for the identifier and on/off options.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "include_n"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 0
                  }
                ]
              },
              {
                "key": "retained",
                "doc": "Keep the category coverage intermediates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "identical",
                "doc": "Compare two files with identical annotation calls.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference-copy.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "Total"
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
                "key": "select-overall",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "category"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "Total"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "category",
            "label": "Measure agreement for one annotation category",
            "doc": "Use the same class filter on the two existing annotation tables. Unknown calls can optionally be counted on the test side.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              },
              {
                "input": "include_n"
              },
              {
                "input": "unknown"
              },
              {
                "input": "run_id"
              },
              {
                "input": "threads"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use the same class filter on the two existing annotation tables. Unknown calls can optionally be counted on the test side.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "MITE"
                  }
                ]
              },
              {
                "key": "ltr",
                "doc": "Read the comparison for the LTR annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "LTR"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "nonltr",
                "doc": "Read the comparison for the nonLTR annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "nonLTR"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "line",
                "doc": "Read the comparison for the LINE annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "LINE"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "sine",
                "doc": "Read the comparison for the SINE annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "SINE"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "tir",
                "doc": "Read the comparison for the TIR annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "TIR"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "helitron",
                "doc": "Read the comparison for the Helitron annotation class.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "Helitron"
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              },
              {
                "key": "unknown",
                "doc": "Count unclassified test calls alongside the chosen category.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "MITE"
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-category",
                "severity": "error",
                "assert": {
                  "op": "any",
                  "args": [
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "LTR"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "nonLTR"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "LINE"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "SINE"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "TIR"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "MITE"
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "category"
                      },
                      "value": "Helitron"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "classified",
            "label": "Compare classified annotations",
            "doc": "Restrict both inputs to classified annotation calls and read the same report columns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              },
              {
                "input": "include_n"
              },
              {
                "input": "unknown"
              },
              {
                "input": "run_id"
              },
              {
                "input": "threads"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "standard"
              },
              {
                "input": "testing"
              },
              {
                "input": "category"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Restrict both inputs to classified annotation calls and read the same report columns.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "Classified"
                  }
                ]
              },
              {
                "key": "unknown",
                "doc": "The Classified branch does not add Unknown calls even with this option supplied.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "genome.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "standard"
                    },
                    "value": {
                      "class": "File",
                      "location": "standard.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "testing"
                    },
                    "value": {
                      "class": "File",
                      "location": "testing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "category"
                    },
                    "value": "Classified"
                  },
                  {
                    "ref": {
                      "input": "unknown"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "run_id"
                    },
                    "value": 17
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-classified",
                "severity": "error",
                "assert": {
                  "op": "eq",
                  "ref": {
                    "input": "category"
                  },
                  "value": "Classified"
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "report"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The numbered comparison completed with empty stdout. Its measurements are in the named report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Invalid categories and missing files can print diagnostics or usage. A failed run may leave temporary links.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "report",
            "label": "Base-level comparison report",
            "doc": "Read the final #Metrics header and data row in <test basename>.rand<id>.<category>.lib.report. TP, TN, FP and FN count bases. Sensitivity is TP/(TP+FN), specificity is TN/(TN+FP), precision is TP/(TP+FP), FDR is one minus precision, and F1 is 2TP/(2TP+FP+FN). Accuracy divides correct bases by all four counts. A zero denominator leaves a rate at zero, and FDR is still one minus precision.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source/conda/share/EDTA/lib-test.pl",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/runtime-01/lib-test-help/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/benchmark-01/numbered/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The reported table and supported numeric constraints are checked. Unique basenames, data formats, coordinate compatibility and optional intermediate files are native filesystem conditions."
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
      "id": "#annotate-existing",
      "class": "CommandLineTool",
      "label": "Summarize existing repeat annotations",
      "doc": "Combine an existing RepeatMasker interval table with the corresponding prior EDTA structural GFF3 and produce annotation tables and a masked FASTA. Prepare a writable job directory containing the two named companions from the same assembly before execution.",
      "baseCommand": [
        "taf-edta",
        "EDTA.pl",
        "--step",
        "anno",
        "--anno",
        "1",
        "--evaluate",
        "0"
      ],
      "inputs": [
        {
          "id": "genome",
          "label": "Genome used for the existing annotations",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--genome",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the FASTA whose reference identifiers and lengths correspond to the existing annotations.\nValue: Supply a readable FASTA with unique sequence identifiers and a plain basename. The prior library and structural GFF3 must match this assembly.\nIf omitted: The annotation stage requires a genome and reports usage when it is missing.\nConditions: The stage writes the normalized genome and uses its basename for the companion files and output names. Work in an isolated writable directory.\nExample: reference.fa is the coordinate system for a single pre-annotated interval in existing.out.",
          "taffish:cli": {
            "origin": "local",
            "long": "--genome"
          }
        },
        {
          "id": "repeatmasker_output",
          "label": "Existing RepeatMasker interval table",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--rmout",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply precomputed homology annotation to the post-annotation stage.\nValue: Use a nonempty RepeatMasker .out table for the same assembly and sequence identifiers as the genome and prior GFF3.\nIf omitted: The native program can invoke RepeatMasker itself. This form requires an existing table.\nConditions: The form selects the anno stage with annotation enabled and classification evaluation disabled. The raw table remains available in the source directory.\nExample: existing.out contains a single interval from position 301 through 1500.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rmout"
          }
        },
        {
          "id": "previous_library",
          "label": "Library from the existing EDTA work directory",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Identify the matching library that the release copies from its previous work into the post-annotation directory.\nValue: Supply the existing nonempty <genome basename>.mod.EDTA.TElib.fa and place a copy with that exact basename in the job working directory.\nIf omitted: There is no command-line option for this companion. A missing copy produced a diagnostic even when the process returned zero.\nConditions: This input documents the native working-directory prerequisite. The current profile cannot arrange these copies automatically. The supplied --rmout table provides the homology hits.\nExample: With reference.fa, the corresponding filename is reference.fa.mod.EDTA.TElib.fa."
        },
        {
          "id": "previous_gff",
          "label": "Prior structural annotation",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Provide the existing structure-derived features to be incorporated into the annotation report.\nValue: Supply the corresponding <genome basename>.mod.EDTA.intact.gff3 and place a copy under that name in the job working directory.\nIf omitted: A run missing the source GFF3 still returned zero on the fixture and continued using only the supplied homology table.\nConditions: The file is located by basename and has no independent CLI flag. Check the input and diagnostic stream before interpreting the merged result.\nExample: reference.fa.mod.EDTA.intact.gff3 in this example is a valid GFF3 header with no structural features."
        },
        {
          "id": "exclude_bed",
          "label": "Intervals to spare from masking",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--exclude",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Provide reference regions to exclude when producing the MAKER-facing masked FASTA.\nValue: Supply a nonempty BED file with sequence identifiers matching the genome. Give it a plain basename.\nIf omitted: The native default supplies no exclusion file.\nConditions: Exclusion can change masked bases while leaving the overall annotation summary unchanged. Read the masked FASTA itself for bases affected.\nExample: exclude.bed spans the one annotated interval. The returned FASTA has zero newly masked bases while the summary still reports 1200 annotated bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--exclude"
          },
          "taffish:nativeDefault": {
            "doc": "The native default supplies no exclusion file."
          }
        },
        {
          "id": "max_divergence",
          "label": "Maximum divergence for the annotation",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--maxdiv"
          },
          "doc": "Purpose: Set the allowed divergence of existing homology hits for the annotation output.\nValue: Supply an integer percentage from 0 to 100 inclusive.\nIf omitted: The release defaults to 40 percent.\nConditions: The MAKER-oriented mask uses its own native filters. With no remaining annotation rows, the density PDF may be absent even when the program returns zero.\nExample: 0 filtered the test hit from the GFF3 and summary while the MAKER FASTA still contained 1200 masked bases.",
          "taffish:cli": {
            "origin": "local",
            "long": "--maxdiv"
          },
          "taffish:nativeDefault": {
            "doc": "The release defaults to 40 percent."
          }
        },
        {
          "id": "threads",
          "label": "Annotation worker count",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--threads"
          },
          "doc": "Purpose: Set processing parallelism during creation of the annotation and mask products.\nValue: Use a positive whole number for these forms. The native short spelling is -t.\nIf omitted: The release defaults to four workers.\nConditions: Only the existing-table annotation stage was exercised here. Run from a writable directory that holds the prior matching files.\nExample: 1 ran the small coordinate fixture. The native -t 2 alias returned the same counted interval.",
          "taffish:cli": {
            "origin": "local",
            "long": "--threads",
            "short": "-t"
          },
          "taffish:nativeDefault": {
            "doc": "The release defaults to four workers."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Stage progress, summary filenames and the percentage masked in the MAKER FASTA. Inspect the named files for quantitative results.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Missing companions can be reported here even if the native process returns zero. With no hits, plotting can report a missing density plot.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "summary",
          "type": "File",
          "label": "Annotation coverage summary",
          "doc": "Read the Total row in *.EDTA.TEanno.sum for annotated base pairs and percent of assembly. This table can differ from the masking in the MAKER FASTA.",
          "outputBinding": {
            "glob": "*.EDTA.TEanno.sum"
          }
        },
        {
          "id": "gff",
          "type": "File",
          "label": "Annotation intervals in GFF3",
          "doc": "The combined GFF3 gives each reference interval, position, strand, class and annotation method. A header-only file can represent zero retained features.",
          "outputBinding": {
            "glob": "*.EDTA.TEanno.gff3"
          }
        },
        {
          "id": "gtf",
          "type": "File",
          "label": "Annotation intervals in GTF",
          "doc": "GTF representation of the annotated features, with sequence identifiers and coordinates from the assembly.",
          "outputBinding": {
            "glob": "*.EDTA.TEanno.gtf"
          }
        },
        {
          "id": "masked",
          "type": "File",
          "label": "MAKER masked FASTA",
          "doc": "Inspect the FASTA sequence for masked positions. The MAKER mask uses its own native filtering. Excluding the example interval leaves zero newly masked bases while the summary still reports 48 percent.",
          "outputBinding": {
            "glob": "*.MAKER.masked"
          }
        },
        {
          "id": "divergence",
          "type": [
            "null",
            "File"
          ],
          "label": "Divergence plot",
          "doc": "PDF showing the divergence distribution for the annotation. Inspect diagnostics if plotting did not complete.",
          "outputBinding": {
            "glob": "*_divergence_plot.pdf"
          }
        },
        {
          "id": "density",
          "type": [
            "null",
            "File"
          ],
          "label": "Density plot",
          "doc": "PDF showing the density of annotated features. It was missing from the tested zero-hit run despite the native zero exit.",
          "outputBinding": {
            "glob": "*.EDTA.TEanno.density_plots.pdf"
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
          "doc": "Stage progress, summary filenames and the percentage masked in the MAKER FASTA. Inspect the named files for quantitative results."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Missing companions can be reported here even if the native process returns zero. With no hits, plotting can report a missing density plot."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "partial",
        "missingInputs": [
          "Other EDTA stages and optional analysis modes."
        ],
        "missingOutputs": [
          "The per-run annotation directory, normalized assembly, temporary files and backup copies are outside the collected report set."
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
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Checked returned GFF3, GTF, summary, masked bases and available PDFs for six existing-annotation runs."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
        },
        {
          "kind": "execution",
          "result": "fail",
          "scope": [
            "A missing prior GFF3 and library produced native diagnostics while still returning zero. Inspect both files and stderr."
          ],
          "date": "2026-12-02",
          "evidence": "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr"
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
                "input": "genome"
              },
              {
                "input": "repeatmasker_output"
              },
              {
                "input": "previous_library"
              },
              {
                "input": "previous_gff"
              },
              {
                "input": "exclude_bed"
              },
              {
                "input": "max_divergence"
              },
              {
                "input": "threads"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-workers",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "threads"
              },
              "value": 1
            },
            "doc": "Use at least one worker for the documented forms.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "threads"
              }
            }
          },
          {
            "key": "percentage",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "max_divergence"
                  },
                  "value": 0
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "max_divergence"
                  },
                  "value": 100
                }
              ]
            },
            "doc": "Supply an integer percentage from 0 through 100.",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "max_divergence"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "combine",
            "label": "Merge previously called annotations",
            "doc": "Stage the two existing companions, then read the supplied RepeatMasker report and the structural GFF3 to write summary, interval and mask products.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "repeatmasker_output"
              },
              {
                "input": "previous_library"
              },
              {
                "input": "previous_gff"
              },
              {
                "input": "exclude_bed"
              },
              {
                "input": "max_divergence"
              },
              {
                "input": "threads"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "repeatmasker_output"
              },
              {
                "input": "previous_library"
              },
              {
                "input": "previous_gff"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Stage the two existing companions, then read the supplied RepeatMasker report and the structural GFF3 to write summary, interval and mask products.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeatmasker_output"
                    },
                    "value": {
                      "class": "File",
                      "location": "existing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_library"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.TElib.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.intact.gff3"
                    }
                  }
                ]
              },
              {
                "key": "no-hits",
                "doc": "Set the annotation cutoff to zero and compare the empty summary with the independently filtered mask.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeatmasker_output"
                    },
                    "value": {
                      "class": "File",
                      "location": "existing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_library"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.TElib.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.intact.gff3"
                    }
                  },
                  {
                    "ref": {
                      "input": "max_divergence"
                    },
                    "value": 0
                  },
                  {
                    "ref": {
                      "input": "threads"
                    },
                    "value": 1
                  }
                ]
              },
              {
                "key": "upper-end",
                "doc": "Use the upper endpoint for existing annotation records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeatmasker_output"
                    },
                    "value": {
                      "class": "File",
                      "location": "existing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_library"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.TElib.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.intact.gff3"
                    }
                  },
                  {
                    "ref": {
                      "input": "max_divergence"
                    },
                    "value": 100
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
                "key": "select-combine",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "exclude_bed"
                    }
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "gff",
              "gtf",
              "masked",
              "divergence",
              "density"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "exclude",
            "label": "Exclude reference intervals from masking",
            "doc": "Supply the exclusion BED with both prior files. Read the returned FASTA and the summary as separate measurements.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "genome"
              },
              {
                "input": "repeatmasker_output"
              },
              {
                "input": "previous_library"
              },
              {
                "input": "previous_gff"
              },
              {
                "input": "exclude_bed"
              },
              {
                "input": "threads"
              },
              {
                "input": "max_divergence"
              }
            ],
            "common": [
              {
                "input": "genome"
              },
              {
                "input": "repeatmasker_output"
              },
              {
                "input": "previous_library"
              },
              {
                "input": "previous_gff"
              },
              {
                "input": "exclude_bed"
              },
              {
                "input": "threads"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply the exclusion BED with both prior files. Read the returned FASTA and the summary as separate measurements.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "genome"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "repeatmasker_output"
                    },
                    "value": {
                      "class": "File",
                      "location": "existing.out"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_library"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.TElib.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "previous_gff"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.mod.EDTA.intact.gff3"
                    }
                  },
                  {
                    "ref": {
                      "input": "exclude_bed"
                    },
                    "value": {
                      "class": "File",
                      "location": "exclude.bed"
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
                "key": "select-exclude",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "exclude_bed"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
                  "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "summary",
              "gff",
              "gtf",
              "masked",
              "divergence",
              "density"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Stage progress, summary filenames and the percentage masked in the MAKER FASTA. Inspect the named files for quantitative results.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Missing companions can be reported here even if the native process returns zero. With no hits, plotting can report a missing density plot.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "summary",
            "label": "Annotation coverage summary",
            "doc": "Read the Total row in *.EDTA.TEanno.sum for annotated base pairs and percent of assembly. This table can differ from the masking in the MAKER FASTA.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "gff",
            "label": "Annotation intervals in GFF3",
            "doc": "The combined GFF3 gives each reference interval, position, strand, class and annotation method. A header-only file can represent zero retained features.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "gtf",
            "label": "Annotation intervals in GTF",
            "doc": "GTF representation of the annotated features, with sequence identifiers and coordinates from the assembly.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "masked",
            "label": "MAKER masked FASTA",
            "doc": "Inspect the FASTA sequence for masked positions. The MAKER mask uses its own native filtering. Excluding the example interval leaves zero newly masked bases while the summary still reports 48 percent.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "divergence",
            "label": "Divergence plot",
            "doc": "PDF showing the divergence distribution for the annotation. Inspect diagnostics if plotting did not complete.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          },
          {
            "key": "density",
            "label": "Density plot",
            "doc": "PDF showing the density of annotated features. It was missing from the tested zero-hit run despite the native zero exit.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/source-crosscheck-01/annotation-evidence.txt",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/existing/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/exclude/observation.json",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/annotation-01/missing-companions/stderr",
              "../../../../../../logs/bio/tools/edta/2.3.0-r2/rev-1/products-01/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "partial",
          "bindings": "partial",
          "results": "partial",
          "basis": "The two prior companion files must already be in the working directory under genome-derived names. This profile cannot stage those side files from their form fields. Relative filenames, shared contig IDs and provenance of prior results are checked outside Core."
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
