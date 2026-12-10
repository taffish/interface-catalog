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
  "taffish:entryBasis": "The tagged package installs FastTree, FastTreeMP, CompareTree.pl, CompareToBootstrap.pl, GammaLogToPaup.pl and reroot.pl from the FastTree project. fasttree and fasttreeMP are executable aliases. Native help and expert usage, file and stream forms, wrapper identity and compile preview are included.",
  "taffish:app": {
    "repository": "https://github.com/taffish/fasttree",
    "name": "fasttree",
    "version": "2.2.0-r1",
    "command": "taf-fasttree"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a FastTree task",
      "doc": "Choose serial or OpenMP inference from an aligned file or stream, a distance matrix, tree comparison, bootstrap annotation, site-log conversion or rerooting. Use -h or --help for the wrapper guide.",
      "baseCommand": [
        "taf-fasttree",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the TAFFISH package guide.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Host query diagnostics appear here if the packaged guide cannot be read.",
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
          "doc": "Read the TAFFISH package guide."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Host query diagnostics appear here if the packaged guide cannot be read."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#release",
            "#preview",
            "#serial-help",
            "#serial-expert",
            "#serial-file",
            "#serial-save-file",
            "#serial-stdin",
            "#serial-save-stdin",
            "#mp-help",
            "#mp-expert",
            "#mp-file",
            "#mp-save-file",
            "#mp-stdin",
            "#mp-save-stdin",
            "#compare-files",
            "#compare-named",
            "#bootstrap-files",
            "#bootstrap-named",
            "#paup",
            "#reroot-midpoint",
            "#reroot-split"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "show",
            "label": "Choose a FastTree task",
            "doc": "Choose serial or OpenMP inference from an aligned file or stream, a distance matrix, tree comparison, bootstrap annotation, site-log conversion or rerooting. Use -h or --help for the wrapper guide.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose serial or OpenMP inference from an aligned file or stream, a distance matrix, tree comparison, bootstrap annotation, site-log conversion or rerooting. Use -h or --help for the wrapper guide.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-help/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the TAFFISH package guide.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Host query diagnostics appear here if the packaged guide cannot be read.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-help/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#release",
      "class": "CommandLineTool",
      "label": "Read the packaging version",
      "doc": "Use --version or -v to inspect the package identity and full version.",
      "baseCommand": [
        "taf-fasttree",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read version: 2.2.0-r1 in the wrapper report.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect stderr if the query fails.",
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
          "doc": "Read version: 2.2.0-r1 in the wrapper report."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect stderr if the query fails."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "doc": "Use --version or -v to inspect the package identity and full version.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use --version or -v to inspect the package identity and full version.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-version/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read version: 2.2.0-r1 in the wrapper report.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect stderr if the query fails.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/host-version/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview the default invocation",
      "doc": "Print the backend command for the default FastTree invocation. For a file preview, use taf-fasttree --compile FastTree alignment.fa.",
      "baseCommand": [
        "taf-fasttree",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Inspect the compiled shell and the selected image and executable.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "An unavailable forced backend reports an error here.",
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
          "doc": "Inspect the compiled shell and the selected image and executable."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "An unavailable forced backend reports an error here."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Preview the default invocation",
            "doc": "Print the backend command for the default FastTree invocation. For a file preview, use taf-fasttree --compile FastTree alignment.fa.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Print the backend command for the default FastTree invocation. For a file preview, use taf-fasttree --compile FastTree alignment.fa.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/compile-docker-default/stdout"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Inspect the compiled shell and the selected image and executable.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/compile-docker-default/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "An unavailable forced backend reports an error here.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/compile-docker-default/stdout"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#serial-help",
      "class": "CommandLineTool",
      "label": "Read common FastTree options",
      "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree",
        "-help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read release, build and usage information on stderr.",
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
          "doc": "Native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read release, build and usage information on stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read common FastTree options",
            "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read release, build and usage information on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#serial-expert",
      "class": "CommandLineTool",
      "label": "Read expert FastTree options",
      "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree",
        "-expert"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read release, build and usage information on stderr.",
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
          "doc": "Native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read release, build and usage information on stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read expert FastTree options",
            "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read release, build and usage information on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#serial-file",
      "class": "CommandLineTool",
      "label": "Serial tree or distance matrix from a file",
      "doc": "Supply the alignment as the last positional file after all options. Use the explicit program name; a bare leading filename selects container command mode. Use aligned equal-length rows and unique identifiers. The default alphabet is protein. PHYLIP continuation lines use the same identifiers or an indented sequence block.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Aligned sequence file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the multiple sequence alignment from this file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use aligned protein or nucleotide FASTA, or interleaved PHYLIP. For multiple datasets select the PHYLIP series task.\nExample: Select protein.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "quote",
          "label": "Quote FASTA identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-quote"
          },
          "doc": "Purpose: Preserve spaces and Newick punctuation in FASTA identifiers and quote them in the tree.\nValue: A switch taking no value.\nIf omitted: The ordinary FASTA name delimiters apply.\nConditions: Use unique FASTA names without a single quote. This option concerns names inside the alignment.\nExample: Enable -quote.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quote"
          }
        },
        {
          "id": "start",
          "label": "Starting trees",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-intree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a starting topology for each input alignment.\nValue: One readable file path.\nIf omitted: FastTree constructs starting trees from the alignment.\nConditions: Match tip names. With -n, supply one tree per alignment. Starting branch lengths are ignored.\nExample: Pass -intree two.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree"
          }
        },
        {
          "id": "shared_start",
          "label": "Reuse a starting tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-intree1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one starting topology for every alignment.\nValue: One readable file path.\nIf omitted: No common starting topology is imposed.\nConditions: Supply one Newick tree with matching tip names. Choose this form when bootstrap alignments share a starting tree.\nExample: Pass -intree1 reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree1"
          }
        },
        {
          "id": "raw",
          "label": "Raw pairwise distances",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-rawdist"
          },
          "doc": "Purpose: Turn off the log correction in minimum-evolution distances and in printed distance matrices.\nValue: A switch taking no value.\nIf omitted: Protein distances are corrected. Nucleotide distances use the Jukes–Cantor correction.\nConditions: For ungapped nucleotides with ordinary scoring, the raw distance is the fraction of differing columns.\nExample: Enable -rawdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rawdist"
          }
        },
        {
          "id": "logdist",
          "label": "Legacy distance spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-logdist"
          },
          "doc": "Purpose: Recognize the historical log-distance option and emit its compatibility message.\nValue: A switch taking no value.\nIf omitted: Log correction already applies unless disabled.\nConditions: This spelling prints a warning. It does not reverse an earlier -rawdist.\nExample: Enable -logdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-logdist"
          }
        },
        {
          "id": "matrix_prefix",
          "label": "Distance table prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-matrix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load the three files obtained by appending .distances, .inverses and .eigenvalues to a common path.\nValue: One runtime-visible path.\nIf omitted: Protein distances use the supplied BLOSUM45-derived matrix. Ordinary nucleotide input uses its native distances.\nConditions: Provide a prefix visible in the runtime, without an extension. A CWL string does not stage these three files. Their coded order, symmetry and eigensystem must agree.\nExample: Pass -matrix metric/dna.",
          "taffish:cli": {
            "origin": "local",
            "short": "-matrix"
          }
        },
        {
          "id": "no_matrix",
          "label": "Disable distance table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-nomatrix"
          },
          "doc": "Purpose: Compare sequence characters without the amino acid dissimilarity matrix.\nValue: A switch taking no value.\nIf omitted: Protein minimum-evolution distances use the built-in BLOSUM45-derived table.\nConditions: The release rejects a simultaneous custom -matrix prefix. This setting concerns distances, independently of the likelihood transition matrix.\nExample: Enable -nomatrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nomatrix"
          }
        },
        {
          "id": "pseudo",
          "label": "Use unit pseudocount weight",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Estimate distances for pairs with little overlapping alignment using the unit weight.\nValue: A switch taking no value.\nIf omitted: The default pseudocount weight is zero.\nConditions: The flag alone uses 1.0. For a different weight use the numeric form.\nExample: Enable -pseudo.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "pseudo_weight",
          "label": "Pseudocount weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Set the numeric contribution used for poorly overlapping sequences.\nValue: One numeric value.\nIf omitted: Without either pseudocount field the weight is zero.\nConditions: The native parser consumes a nonnegative numeric token beginning with a digit. Zero disables the contribution.\nExample: Pass -pseudo 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "nj",
          "label": "Unweighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-nj"
          },
          "doc": "Purpose: Select regular unweighted neighbor joins.\nValue: A switch taking no value.\nIf omitted: Regular neighbor joining is the default.\nConditions: This choice affects the joining procedure.\nExample: Enable -nj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nj"
          }
        },
        {
          "id": "bionj",
          "label": "Weighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-bionj"
          },
          "doc": "Purpose: Apply BIONJ-style weighting to joins and nearest-neighbor rearrangements.\nValue: A switch taking no value.\nIf omitted: Unweighted joins are used.\nConditions: Select it when weighted joins are intended.\nExample: Enable -bionj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-bionj"
          }
        },
        {
          "id": "slow",
          "label": "Exhaustive joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-slow"
          },
          "doc": "Purpose: Compare candidate joins exhaustively.\nValue: A switch taking no value.\nIf omitted: The normal visible-set and top-hit heuristics are used.\nConditions: The binary rejects combining -slow and -fastest.\nExample: Enable -slow.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slow"
          }
        },
        {
          "id": "fastest",
          "label": "Fastest joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-fastest"
          },
          "doc": "Purpose: Search the visible candidates and update out-distances lazily.\nValue: A switch taking no value.\nIf omitted: The normal joining search is used.\nConditions: Enables second-level top hits and changes the refresh fraction to 0.5. A later -no2nd or -refresh can override its corresponding setting.\nExample: Enable -fastest.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fastest"
          }
        },
        {
          "id": "top",
          "label": "Enable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-top"
          },
          "doc": "Purpose: Re-enable lists of promising join partners.\nValue: A switch taking no value.\nIf omitted: Top-hit lists are enabled by default.\nConditions: An active multiplier governs list size. Use -topm to give an explicit multiplier.\nExample: Enable -top.",
          "taffish:cli": {
            "origin": "local",
            "short": "-top"
          }
        },
        {
          "id": "no_top",
          "label": "Disable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-notop"
          },
          "doc": "Purpose: Set the top-hit multiplier to zero and compare partners without those lists.\nValue: A switch taking no value.\nIf omitted: The list multiplier starts at 1.0.\nConditions: A positive later -topm can re-enable the lists.\nExample: Enable -notop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-notop"
          }
        },
        {
          "id": "top_multiplier",
          "label": "Top-hit list multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-topm"
          },
          "doc": "Purpose: Scale the target list size by the square root of the number of sequences.\nValue: One numeric value.\nIf omitted: The multiplier is 1.0.\nConditions: Use a positive value when setting -close or -refresh. Zero disables list use.\nExample: Pass -topm 1.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-topm"
          }
        },
        {
          "id": "close",
          "label": "Close-neighbor fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-close"
          },
          "doc": "Purpose: Set the distance fraction used to identify a close neighbor for top-hit estimation.\nValue: One numeric value.\nIf omitted: The release chooses its normal close-neighbor heuristic.\nConditions: The fraction must be strictly between zero and one and the list multiplier must be positive.\nExample: Pass -close 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-close"
          }
        },
        {
          "id": "refresh",
          "label": "Top-hit refresh fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-refresh"
          },
          "doc": "Purpose: Refresh a join's list when its usable fraction falls below this value.\nValue: One numeric value.\nIf omitted: The initial fraction is 0.8. The -fastest switch sets it to 0.5.\nConditions: Supply a fraction strictly between zero and one with active top-hit lists.\nExample: Pass -refresh 0.6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-refresh"
          }
        },
        {
          "id": "second",
          "label": "Second-level top hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-2nd"
          },
          "doc": "Purpose: Enable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The ordinary search starts with this heuristic disabled.\nConditions: The fastest search already enables it.\nExample: Enable -2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2nd"
          }
        },
        {
          "id": "no_second",
          "label": "Disable second-level lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-no2nd"
          },
          "doc": "Purpose: Disable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The normal search leaves it disabled. Fastest mode enables it.\nConditions: Place after -fastest to use the fastest search without second-level lists.\nExample: Enable -no2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-no2nd"
          }
        },
        {
          "id": "slow_nni",
          "label": "Thorough rearrangement search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-slownni"
          },
          "doc": "Purpose: Turn off the heuristic that skips apparently constant subtrees during NNI refinement.\nValue: A switch taking no value.\nIf omitted: FastTree uses the fast NNI heuristic.\nConditions: This affects minimum-evolution and likelihood refinement when their rounds are active.\nExample: Enable -slownni.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slownni"
          }
        },
        {
          "id": "nni",
          "label": "Minimum-evolution NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-nni"
          },
          "doc": "Purpose: Set the number of minimum-evolution nearest-neighbor interchange rounds.\nValue: One integer.\nIf omitted: The release derives the normal round limit from sequence count.\nConditions: Setting zero also clears the current SPR round count. An explicit later -spr can set it again.\nExample: Pass -nni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nni"
          }
        },
        {
          "id": "spr",
          "label": "Subtree pruning rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-spr"
          },
          "doc": "Purpose: Set the number of minimum-evolution subtree-prune-regraft rounds.\nValue: One integer.\nIf omitted: The normal starting value is two rounds.\nConditions: The selected topology-refinement mode can turn these rounds off.\nExample: Pass -spr 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-spr"
          }
        },
        {
          "id": "spr_length",
          "label": "Maximum SPR move length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-sprlength"
          },
          "doc": "Purpose: Limit the distance a subtree can move in an SPR round.\nValue: One integer.\nIf omitted: The default maximum move length is 10.\nConditions: This applies when SPR rounds run.\nExample: Pass -sprlength 6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sprlength"
          }
        },
        {
          "id": "ml_nni",
          "label": "Likelihood NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-mlnni"
          },
          "doc": "Purpose: Set the maximum number of approximately maximum-likelihood NNI rounds.\nValue: One integer.\nIf omitted: FastTree derives the regular limit from the number of sequences.\nConditions: Zero turns off these topology moves. The -mllen mode can still optimize branch lengths.\nExample: Pass -mlnni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlnni"
          }
        },
        {
          "id": "ml_accuracy",
          "label": "Likelihood optimization rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-mlacc"
          },
          "doc": "Purpose: Control how thoroughly the five branches are optimized around an NNI.\nValue: One integer.\nIf omitted: The usual level is 1, with extra work for close alternatives.\nConditions: Choose an integer of at least 1. Levels 2 and 3 apply additional optimization.\nExample: Pass -mlacc 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlacc"
          }
        },
        {
          "id": "no_ml",
          "label": "Turn off likelihood refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-noml"
          },
          "doc": "Purpose: Disable maximum-likelihood NNI rounds for a minimum-evolution tree.\nValue: A switch taking no value.\nIf omitted: Likelihood refinement normally runs.\nConditions: With support enabled, this mode reports local minimum-evolution bootstrap support. The separate -nome switch affects minimum-evolution moves.\nExample: Enable -noml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noml"
          }
        },
        {
          "id": "ml_length",
          "label": "Optimize likelihood branch lengths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-mllen"
          },
          "doc": "Purpose: Optimize branch lengths without likelihood NNI topology moves.\nValue: A switch taking no value.\nIf omitted: Normal likelihood refinement can also change topology.\nConditions: Combine with -nome and a chosen starting tree to retain its topology while optimizing lengths.\nExample: Enable -mllen.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mllen"
          }
        },
        {
          "id": "no_me",
          "label": "Skip minimum-evolution refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-nome"
          },
          "doc": "Purpose: Turn off the minimum-evolution NNI and SPR rounds.\nValue: A switch taking no value.\nIf omitted: Minimum-evolution NNI and SPR normally run.\nConditions: Select a starting topology to refine a specified tree.\nExample: Enable -nome.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nome"
          }
        },
        {
          "id": "exact",
          "label": "Legacy exact-posterior spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-exactml"
          },
          "doc": "Purpose: Print the compatibility notice for exact posterior computation.\nValue: A switch taking no value.\nIf omitted: Exact posteriors are already the default.\nConditions: The alias -mlexact gives the same notice. This flag does not undo an earlier approximate-posterior switch.\nExample: Enable -exactml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-exactml"
          }
        },
        {
          "id": "approx",
          "label": "Approximate ancestral posteriors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-approxml"
          },
          "doc": "Purpose: Use the approximate posterior calculation during likelihood work.\nValue: A switch taking no value.\nIf omitted: The exact calculation is used.\nConditions: The equivalent spelling -mlapprox is accepted. This setting concerns the likelihood phase.\nExample: Enable -approxml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-approxml"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "rates",
          "label": "Six fixed GTR rates",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "-gtrrates"
          },
          "doc": "Purpose: Set the AC, AG, AT, CG, CT and GT substitution rates in that order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Rates are handled by the chosen native likelihood model.\nConditions: Pass six separate numbers, each at least 0.00001, for a nucleotide likelihood analysis.\nExample: Pass -gtrrates 1 2 1 1 2 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrrates"
          }
        },
        {
          "id": "frequencies",
          "label": "Four fixed base frequencies",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-gtrfreq"
          },
          "doc": "Purpose: Set stationary frequencies in A, C, G, T order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Use the frequency handling of the selected native likelihood model.\nConditions: Supply four separate numbers, each at least 0.00001. The sum must be within 0.01 of one. The binary renormalizes accepted values.\nExample: Pass -gtrfreq 0.25 0.25 0.25 0.25.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrfreq"
          }
        },
        {
          "id": "lg",
          "label": "LG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-lg"
          },
          "doc": "Purpose: Use the Le–Gascuel amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -lg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lg"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "transition",
          "label": "Custom protein transition matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-trans",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a tab-delimited amino acid transition matrix and stationary frequencies.\nValue: One readable file path.\nIf omitted: The native protein model supplies the transition matrix.\nConditions: Use amino acid order ARNDCQEGHILKMFPSTWYV and an additional * frequency column. The binary rejects use with -nt. The distribution includes wag.mat.\nExample: Pass -trans wag.mat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-trans"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "no_categories",
          "label": "Use one site rate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-nocat"
          },
          "doc": "Purpose: Set the number of rate categories to one.\nValue: A switch taking no value.\nIf omitted: The default is twenty site-rate categories.\nConditions: A one-category run does not generate the multi-category Gamma site-score block.\nExample: Enable -nocat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nocat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "constraint",
          "label": "Constraint alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "-constraints",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Favor splits encoded by columns of a second alignment.\nValue: One readable file path.\nIf omitted: Search proceeds without these topology penalties.\nConditions: Use aligned 0, 1 and gap characters and identifiers matching the main alignment. Constraints may be violated. Inspect the final diagnostic.\nExample: Pass -constraints constraint.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraints"
          }
        },
        {
          "id": "constraint_weight",
          "label": "Constraint penalty",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-constraintWeight"
          },
          "doc": "Purpose: Set the tree-length penalty multiplied by violated constraints.\nValue: One numeric value.\nIf omitted: The default weight is 100.0.\nConditions: The numeric value must be greater than zero. It affects a run supplied with a constraint alignment.\nExample: Pass -constraintWeight 50.0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraintWeight"
          }
        },
        {
          "id": "resamples",
          "label": "Local support resamples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-boot"
          },
          "doc": "Purpose: Set the count of site resamples used for local support estimates.\nValue: One integer.\nIf omitted: The usual count is 1000.\nConditions: A positive count requests support. A count of zero disables it. These local values differ from support over separate input trees.\nExample: Pass -boot 32.",
          "taffish:cli": {
            "origin": "local",
            "short": "-boot"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-seed"
          },
          "doc": "Purpose: Initialize the native random number generator.\nValue: One integer seed.\nIf omitted: The built-in generator initializes its default sequence when needed.\nConditions: A fixed integer can repeat the sampling sequence under the same execution conditions.\nExample: Pass -seed 19.",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "verbose",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Set the integer native verbosity level.\nValue: One integer.\nIf omitted: Normal progress and model information are reported.\nConditions: A higher level emits more internals. Capture stderr when comparing runs.\nExample: Pass -verbose 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "-quiet"
          },
          "doc": "Purpose: Turn off the usual progress and model summaries.\nValue: A switch taking no value.\nIf omitted: The binary normally reports its settings and progress.\nConditions: Errors may still appear on stderr.\nExample: Enable -quiet.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quiet"
          }
        },
        {
          "id": "no_progress",
          "label": "Suppress the progress indicator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-nopr"
          },
          "doc": "Purpose: Turn off the progress indicator alone.\nValue: A switch taking no value.\nIf omitted: The progress indicator is normally available.\nConditions: Other diagnostics, including the model summary, can still appear.\nExample: Enable -nopr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nopr"
          }
        },
        {
          "id": "make_matrix",
          "label": "Write a distance matrix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-makematrix"
          },
          "doc": "Purpose: Print a PHYLIP-style square distance table to stdout.\nValue: A switch taking no value.\nIf omitted: The calculation produces a Newick tree.\nConditions: The matrix bypasses tree inference. Supplying -out still opens or truncates that path and leaves it empty.\nExample: Enable -makematrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-makematrix"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: No separate run log is written.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: Trees go to standard output.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "trees",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named tree files",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.nwk",
              "*/*.nwk",
              "*.tree",
              "*/*.tree",
              "*.tre",
              "*/*.tre"
            ]
          }
        },
        {
          "id": "run_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named run logs",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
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
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Named output collection recognizes .nwk, .tree, .tre and .log at the job root and one non-hidden subdirectory. Retrieve other writable destinations separately. A zero-byte path opened by -out during -makematrix is not matrix data."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "fasttree"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "quote"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "raw"
              },
              {
                "input": "logdist"
              },
              {
                "input": "matrix_prefix"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "nj"
              },
              {
                "input": "bionj"
              },
              {
                "input": "slow"
              },
              {
                "input": "fastest"
              },
              {
                "input": "top"
              },
              {
                "input": "no_top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "no_me"
              },
              {
                "input": "exact"
              },
              {
                "input": "approx"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "categories"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "constraint"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "The alignment count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "The category count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          },
          {
            "key": "positive-ml-accuracy",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "ml_accuracy"
              },
              "value": 1
            },
            "doc": "The optimization accuracy must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ml_accuracy"
              }
            }
          },
          {
            "key": "positive-constraint-weight",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "constraint_weight"
              },
              "value": 0
            },
            "doc": "The constraint penalty must be greater than zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "constraint_weight"
              }
            }
          },
          {
            "key": "pseudocount-value",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pseudo_weight"
              },
              "value": 0
            },
            "doc": "A numeric pseudocount weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pseudo_weight"
              }
            }
          },
          {
            "key": "fraction-close",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "close"
              }
            }
          },
          {
            "key": "fraction-refresh",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "refresh"
              }
            }
          },
          {
            "key": "tuning-with-disabled-lists",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "top_multiplier"
              }
            },
            "doc": "After -notop, explicitly re-enable the multiplier before tuning the lists.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_top"
                  },
                  "value": true
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "tuning-multiplier",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "top_multiplier"
              },
              "value": 0
            },
            "doc": "The multiplier in effect when tuning lists must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "top_multiplier"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "search-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "fastest"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fastest"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The release rejects slow and fastest together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "slow"
              },
              "value": true
            }
          },
          {
            "key": "protein-transition",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "nt"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "nt"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The custom transition matrix is accepted only for protein alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "transition"
              }
            }
          },
          {
            "key": "distance-table-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "no_matrix"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_matrix"
                  },
                  "value": false
                }
              ]
            },
            "doc": "A named distance table cannot be combined with -nomatrix.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_prefix"
              }
            }
          },
          {
            "key": "count-rates",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "rates"
              },
              "min": 6,
              "max": 6
            },
            "doc": "Supply exactly 6 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rates"
              }
            }
          },
          {
            "key": "count-frequencies",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "frequencies"
              },
              "min": 4,
              "max": 4
            },
            "doc": "Supply exactly 4 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frequencies"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "protein",
            "label": "Infer a protein tree",
            "doc": "Read one aligned amino acid dataset and inspect the Newick topology, branch lengths and available local support.",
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
                "input": "raw"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "approx"
              },
              {
                "input": "no_support"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "nt"
              }
            ],
            "common": [
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default JTT tree from six aligned protein sequences.",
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
                      "location": "protein.fa"
                    }
                  }
                ]
              },
              {
                "key": "lg",
                "doc": "Use LG for the protein likelihood calculation.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "wag",
                "doc": "Use WAG for the protein likelihood calculation.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "transition",
                "doc": "Load the release's WAG table as a staged File.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "transition"
                    },
                    "value": {
                      "class": "File",
                      "location": "wag.mat"
                    }
                  }
                ]
              },
              {
                "key": "uncorrected-profile",
                "doc": "Compare using unweighted residue mismatches and approximate posteriors, without local support.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_matrix"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "approx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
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
                              "input": "nt"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nt"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "nucleotide",
            "label": "Infer a nucleotide tree",
            "doc": "Select the nucleotide alphabet for aligned DNA. The default likelihood model is Jukes–Cantor; GTR can estimate or accept fixed parameters.",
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
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "no_support"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "quote"
              },
              {
                "input": "quiet"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default nucleotide tree and inspect the tip labels.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "estimate-gtr",
                "doc": "Use the generalized time-reversible nucleotide model.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fixed-gtr",
                "doc": "Pass six AC/AG/AT/CG/CT/GT rates and four A/C/G/T frequencies as individual numbers.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": [
                      1,
                      2,
                      1,
                      1,
                      2,
                      1
                    ]
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": [
                      0.25,
                      0.25,
                      0.25,
                      0.25
                    ]
                  }
                ]
              },
              {
                "key": "quote",
                "doc": "Preserve the six sample identifiers containing spaces in the FASTA headings.",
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
                      "location": "quoted.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Suppress ordinary progress and model diagnostics.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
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
                "key": "verbose",
                "doc": "Increase diagnostic detail while suppressing the progress indicator.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_progress"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nt"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "series",
            "label": "Infer one tree per PHYLIP alignment",
            "doc": "Give the alignment count and a file or stream containing that many PHYLIP alignments. Read one Newick tree per line in input order.",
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two interleaved nucleotide alignments in sequence.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "separate-starts",
                "doc": "Read one starting tree per alignment from two.nwk.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              },
              {
                "key": "shared-start",
                "doc": "Reuse the first starting topology for both alignments.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "shared_start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-series",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "number"
                      },
                      "value": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "save-tree",
            "label": "Save a named tree and optional log",
            "doc": "Write Newick to the selected path. Use a separate log path to retain the pre-final trees, settings and scores.",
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
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gtr"
              },
              {
                "input": "log_name"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the default nucleotide tree as tree.nwk.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.nwk"
                  }
                ]
              },
              {
                "key": "with-log",
                "doc": "Write one GTR tree to inferred.nwk and the intermediate records to fit.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "inferred.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "fit.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save-tree",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "gamma-scores",
            "label": "Save tree and site likelihoods",
            "doc": "Request a Gamma likelihood fit with multiple rate categories and a log. The Gamma20 records feed the PAUP-format helper. Sum the unrounded site scores conceptually, allowing for printed rounding.",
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
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "verbose"
              },
              {
                "input": "categories"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "no_ml"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the 96 site scores and the GTR tree's Gamma20 log likelihood to run.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "run.log"
                  }
                ]
              },
              {
                "key": "four-categories",
                "doc": "Write Gamma4 records to four.log. The PAUP converter only emits its header for this file.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "four.log"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the rescaled tree to gamma.nwk and 20-category records to gamma.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "gamma.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "gamma.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gamma-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gamma"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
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
                              "input": "no_categories"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_categories"
                          },
                          "value": false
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
                              "input": "categories"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "categories"
                          },
                          "value": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ml_length"
                          },
                          "value": true
                        },
                        {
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
                                      "input": "no_ml"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "no_ml"
                                  },
                                  "value": false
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
                                      "input": "ml_nni"
                                    }
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "ml_nni"
                                  },
                                  "value": 0
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "distances",
            "label": "Calculate a pairwise distance matrix",
            "doc": "Return the PHYLIP-style square matrix on stdout. Row order follows the alignment. Leave the tree output path unused to avoid opening an empty file.",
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
                "input": "nt"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "number"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "raw"
              },
              {
                "input": "matrix_prefix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the Jukes–Cantor-corrected nucleotide matrix.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Return observed pairwise differences per aligned nucleotide site.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Make metric/dna.distances, .inverses and .eigenvalues available at the shared prefix, then request the raw table.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_prefix"
                    },
                    "value": "metric/dna"
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Compute the protein distance matrix with the default residue dissimilarities.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-distances",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "distance"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "support",
            "label": "Calculate or suppress local support",
            "doc": "Inspect internal labels on the inferred tree. Positive resample counts use local resampling, while -nosupport removes support labels.",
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
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request 32 local support resamples using seed 19.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "omit",
                "doc": "Keep the tree and branch lengths while omitting local support labels.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "minimum-evolution",
                "doc": "Use minimum-evolution bootstrap support with 20 local resamples.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_ml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "spr"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "spr_length"
                    },
                    "value": 6
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-support",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "resamples"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_support"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "refine",
            "label": "Refine a chosen starting topology",
            "doc": "Supply a tree with tip names matching the alignment. Select the refinement phases and inspect branch lengths on the result.",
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
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "shared_start"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Optimize likelihood lengths on the supplied topology by disabling both sets of topology moves.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_me"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_length"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "local-moves",
                "doc": "Start at the reference topology and run two likelihood NNI rounds at accuracy two.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "start"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "shared_start"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "constraints",
            "label": "Favor a specified split",
            "doc": "Supply the aligned 0/1/gap constraint columns and inspect the violation count in diagnostics alongside the tree.",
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
                "input": "nt"
              },
              {
                "input": "constraint"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Support the A/B split encoded by the named constraint alignment.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Set the constraint-violation penalty to 50.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "constraint_weight"
                    },
                    "value": 50.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-constraints",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "constraint"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "joining",
            "label": "Adjust tree search and distance heuristics",
            "doc": "Select one joining or refinement strategy for the prepared alignment. Compare the Newick topology and the search summary.",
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
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "nj"
              },
              {
                "input": "top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "slow"
              },
              {
                "input": "no_top"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "exact"
              },
              {
                "input": "logdist"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the fastest search with weighted joins and explicitly disable second-level top hits.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bionj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fastest"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_second"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow_nni"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_categories"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "top-hits",
                "doc": "Use regular joins with list size 1.2 times the square root of the sequence count, close fraction 0.7 and refresh fraction 0.6.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top_multiplier"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "close"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "refresh"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "exhaustive",
                "doc": "Use exhaustive joins, turn off top-hit lists and weight pseudocounts by 0.7.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo_weight"
                    },
                    "value": 0.7
                  }
                ]
              },
              {
                "key": "unit-pseudocount",
                "doc": "Use the bare pseudocount switch with its native unit weight.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Request the legacy spellings for exact posteriors and log distances and inspect their compatibility messages.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "logdist"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joining",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fastest"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "slow"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "top"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pseudo"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pseudo_weight"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "newick",
            "label": "Newick on standard output",
            "doc": "Read one tree per alignment on stdout. Local support labels, when requested, are internal-node proportions. Branch lengths describe inferred distances.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_name"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "named-tree",
            "label": "Named Newick file",
            "doc": "The selected -out file contains one Newick tree per alignment. Check the leaf identifiers and branch lengths in that file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_name"
                  }
                }
              ]
            }
          },
          {
            "key": "distance",
            "label": "Pairwise distance table",
            "doc": "Read the sequence count, then labeled rows of the square PHYLIP-style matrix from stdout. The -out path remains empty in this mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "make_matrix"
              },
              "value": true
            }
          },
          {
            "key": "runlog",
            "label": "Run and likelihood log",
            "doc": "Read the selected -log file. In a 20-category Gamma fit inspect Gamma20LogLk for the tree score and Gamma20 rows for zero-based site indices and log likelihoods.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log_name"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "All native parser switches are accounted for, including documented alternative spellings. Numeric vector element bounds, rate-frequency sums, alignment and companion-file contents, and runtime path visibility require native checks. Stream and file forms are separate. Explicit aliases use the canonical binding shown. Arbitrary named destinations need separate collection."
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
      "id": "#serial-save-file",
      "class": "CommandLineTool",
      "label": "Save named serial tree and log from an alignment file",
      "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Aligned sequence input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read aligned FASTA or interleaved PHYLIP from this positional file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: All rows must have equal length and unique identifiers.\nExample: Select dna.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tree",
          "type": "File",
          "label": "Named Newick tree",
          "doc": "The -out file, containing one Newick tree per alignment.",
          "outputBinding": {
            "glob": "$(inputs.tree_name)"
          }
        },
        {
          "id": "log",
          "type": "File",
          "label": "Named run log",
          "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
          "outputBinding": {
            "glob": "$(inputs.log_name)"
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
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This focused form exposes common model, support, count and likelihood settings. The serial-file form documents the other FastTree options."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "gtr"
              },
              {
                "input": "wag"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "named",
            "label": "Return the chosen tree and log files",
            "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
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
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "number"
              },
              {
                "input": "categories"
              },
              {
                "input": "wag"
              },
              {
                "input": "no_support"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "result.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "model.trace"
                  }
                ]
              },
              {
                "key": "gamma",
                "doc": "Save the 20-category GTR result and per-site likelihoods using two extension-independent names.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "rates.data"
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Fit the WAG protein model without support labels and collect the file paths exactly.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "protein.out"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "protein.run"
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two PHYLIP alignments and collect their trees and run records.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "pair.results"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "pair.notes"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "tree_name"
                        },
                        {
                          "input": "log_name"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tree",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "tree",
            "label": "Named Newick tree",
            "doc": "The -out file, containing one Newick tree per alignment.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Named run log",
            "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The scenario collects two named products using the supplied literal relative output paths. Preserve separate paths for stdout, stderr, inputs, tree and log. The full native option set is available in the corresponding general tree form."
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
      "id": "#serial-stdin",
      "class": "CommandLineTool",
      "label": "Serial tree or distance matrix from stdin",
      "doc": "Read one finite aligned FASTA or interleaved PHYLIP from standard input. A shell user can also pipe an alignment to taf-fasttree FastTree. Use aligned equal-length rows and unique identifiers. The default alphabet is protein. PHYLIP continuation lines use the same identifiers or an indented sequence block.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Aligned data for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Feed aligned characters and identifiers over standard input.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use aligned protein or nucleotide FASTA, or interleaved PHYLIP. For multiple datasets select the PHYLIP series task.\nExample: Select protein.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "quote",
          "label": "Quote FASTA identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-quote"
          },
          "doc": "Purpose: Preserve spaces and Newick punctuation in FASTA identifiers and quote them in the tree.\nValue: A switch taking no value.\nIf omitted: The ordinary FASTA name delimiters apply.\nConditions: Use unique FASTA names without a single quote. This option concerns names inside the alignment.\nExample: Enable -quote.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quote"
          }
        },
        {
          "id": "start",
          "label": "Starting trees",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-intree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a starting topology for each input alignment.\nValue: One readable file path.\nIf omitted: FastTree constructs starting trees from the alignment.\nConditions: Match tip names. With -n, supply one tree per alignment. Starting branch lengths are ignored.\nExample: Pass -intree two.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree"
          }
        },
        {
          "id": "shared_start",
          "label": "Reuse a starting tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-intree1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one starting topology for every alignment.\nValue: One readable file path.\nIf omitted: No common starting topology is imposed.\nConditions: Supply one Newick tree with matching tip names. Choose this form when bootstrap alignments share a starting tree.\nExample: Pass -intree1 reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree1"
          }
        },
        {
          "id": "raw",
          "label": "Raw pairwise distances",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-rawdist"
          },
          "doc": "Purpose: Turn off the log correction in minimum-evolution distances and in printed distance matrices.\nValue: A switch taking no value.\nIf omitted: Protein distances are corrected. Nucleotide distances use the Jukes–Cantor correction.\nConditions: For ungapped nucleotides with ordinary scoring, the raw distance is the fraction of differing columns.\nExample: Enable -rawdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rawdist"
          }
        },
        {
          "id": "logdist",
          "label": "Legacy distance spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-logdist"
          },
          "doc": "Purpose: Recognize the historical log-distance option and emit its compatibility message.\nValue: A switch taking no value.\nIf omitted: Log correction already applies unless disabled.\nConditions: This spelling prints a warning. It does not reverse an earlier -rawdist.\nExample: Enable -logdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-logdist"
          }
        },
        {
          "id": "matrix_prefix",
          "label": "Distance table prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-matrix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load the three files obtained by appending .distances, .inverses and .eigenvalues to a common path.\nValue: One runtime-visible path.\nIf omitted: Protein distances use the supplied BLOSUM45-derived matrix. Ordinary nucleotide input uses its native distances.\nConditions: Provide a prefix visible in the runtime, without an extension. A CWL string does not stage these three files. Their coded order, symmetry and eigensystem must agree.\nExample: Pass -matrix metric/dna.",
          "taffish:cli": {
            "origin": "local",
            "short": "-matrix"
          }
        },
        {
          "id": "no_matrix",
          "label": "Disable distance table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-nomatrix"
          },
          "doc": "Purpose: Compare sequence characters without the amino acid dissimilarity matrix.\nValue: A switch taking no value.\nIf omitted: Protein minimum-evolution distances use the built-in BLOSUM45-derived table.\nConditions: The release rejects a simultaneous custom -matrix prefix. This setting concerns distances, independently of the likelihood transition matrix.\nExample: Enable -nomatrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nomatrix"
          }
        },
        {
          "id": "pseudo",
          "label": "Use unit pseudocount weight",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Estimate distances for pairs with little overlapping alignment using the unit weight.\nValue: A switch taking no value.\nIf omitted: The default pseudocount weight is zero.\nConditions: The flag alone uses 1.0. For a different weight use the numeric form.\nExample: Enable -pseudo.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "pseudo_weight",
          "label": "Pseudocount weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Set the numeric contribution used for poorly overlapping sequences.\nValue: One numeric value.\nIf omitted: Without either pseudocount field the weight is zero.\nConditions: The native parser consumes a nonnegative numeric token beginning with a digit. Zero disables the contribution.\nExample: Pass -pseudo 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "nj",
          "label": "Unweighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-nj"
          },
          "doc": "Purpose: Select regular unweighted neighbor joins.\nValue: A switch taking no value.\nIf omitted: Regular neighbor joining is the default.\nConditions: This choice affects the joining procedure.\nExample: Enable -nj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nj"
          }
        },
        {
          "id": "bionj",
          "label": "Weighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-bionj"
          },
          "doc": "Purpose: Apply BIONJ-style weighting to joins and nearest-neighbor rearrangements.\nValue: A switch taking no value.\nIf omitted: Unweighted joins are used.\nConditions: Select it when weighted joins are intended.\nExample: Enable -bionj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-bionj"
          }
        },
        {
          "id": "slow",
          "label": "Exhaustive joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-slow"
          },
          "doc": "Purpose: Compare candidate joins exhaustively.\nValue: A switch taking no value.\nIf omitted: The normal visible-set and top-hit heuristics are used.\nConditions: The binary rejects combining -slow and -fastest.\nExample: Enable -slow.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slow"
          }
        },
        {
          "id": "fastest",
          "label": "Fastest joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-fastest"
          },
          "doc": "Purpose: Search the visible candidates and update out-distances lazily.\nValue: A switch taking no value.\nIf omitted: The normal joining search is used.\nConditions: Enables second-level top hits and changes the refresh fraction to 0.5. A later -no2nd or -refresh can override its corresponding setting.\nExample: Enable -fastest.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fastest"
          }
        },
        {
          "id": "top",
          "label": "Enable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-top"
          },
          "doc": "Purpose: Re-enable lists of promising join partners.\nValue: A switch taking no value.\nIf omitted: Top-hit lists are enabled by default.\nConditions: An active multiplier governs list size. Use -topm to give an explicit multiplier.\nExample: Enable -top.",
          "taffish:cli": {
            "origin": "local",
            "short": "-top"
          }
        },
        {
          "id": "no_top",
          "label": "Disable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-notop"
          },
          "doc": "Purpose: Set the top-hit multiplier to zero and compare partners without those lists.\nValue: A switch taking no value.\nIf omitted: The list multiplier starts at 1.0.\nConditions: A positive later -topm can re-enable the lists.\nExample: Enable -notop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-notop"
          }
        },
        {
          "id": "top_multiplier",
          "label": "Top-hit list multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-topm"
          },
          "doc": "Purpose: Scale the target list size by the square root of the number of sequences.\nValue: One numeric value.\nIf omitted: The multiplier is 1.0.\nConditions: Use a positive value when setting -close or -refresh. Zero disables list use.\nExample: Pass -topm 1.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-topm"
          }
        },
        {
          "id": "close",
          "label": "Close-neighbor fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-close"
          },
          "doc": "Purpose: Set the distance fraction used to identify a close neighbor for top-hit estimation.\nValue: One numeric value.\nIf omitted: The release chooses its normal close-neighbor heuristic.\nConditions: The fraction must be strictly between zero and one and the list multiplier must be positive.\nExample: Pass -close 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-close"
          }
        },
        {
          "id": "refresh",
          "label": "Top-hit refresh fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-refresh"
          },
          "doc": "Purpose: Refresh a join's list when its usable fraction falls below this value.\nValue: One numeric value.\nIf omitted: The initial fraction is 0.8. The -fastest switch sets it to 0.5.\nConditions: Supply a fraction strictly between zero and one with active top-hit lists.\nExample: Pass -refresh 0.6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-refresh"
          }
        },
        {
          "id": "second",
          "label": "Second-level top hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-2nd"
          },
          "doc": "Purpose: Enable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The ordinary search starts with this heuristic disabled.\nConditions: The fastest search already enables it.\nExample: Enable -2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2nd"
          }
        },
        {
          "id": "no_second",
          "label": "Disable second-level lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-no2nd"
          },
          "doc": "Purpose: Disable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The normal search leaves it disabled. Fastest mode enables it.\nConditions: Place after -fastest to use the fastest search without second-level lists.\nExample: Enable -no2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-no2nd"
          }
        },
        {
          "id": "slow_nni",
          "label": "Thorough rearrangement search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-slownni"
          },
          "doc": "Purpose: Turn off the heuristic that skips apparently constant subtrees during NNI refinement.\nValue: A switch taking no value.\nIf omitted: FastTree uses the fast NNI heuristic.\nConditions: This affects minimum-evolution and likelihood refinement when their rounds are active.\nExample: Enable -slownni.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slownni"
          }
        },
        {
          "id": "nni",
          "label": "Minimum-evolution NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-nni"
          },
          "doc": "Purpose: Set the number of minimum-evolution nearest-neighbor interchange rounds.\nValue: One integer.\nIf omitted: The release derives the normal round limit from sequence count.\nConditions: Setting zero also clears the current SPR round count. An explicit later -spr can set it again.\nExample: Pass -nni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nni"
          }
        },
        {
          "id": "spr",
          "label": "Subtree pruning rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-spr"
          },
          "doc": "Purpose: Set the number of minimum-evolution subtree-prune-regraft rounds.\nValue: One integer.\nIf omitted: The normal starting value is two rounds.\nConditions: The selected topology-refinement mode can turn these rounds off.\nExample: Pass -spr 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-spr"
          }
        },
        {
          "id": "spr_length",
          "label": "Maximum SPR move length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-sprlength"
          },
          "doc": "Purpose: Limit the distance a subtree can move in an SPR round.\nValue: One integer.\nIf omitted: The default maximum move length is 10.\nConditions: This applies when SPR rounds run.\nExample: Pass -sprlength 6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sprlength"
          }
        },
        {
          "id": "ml_nni",
          "label": "Likelihood NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-mlnni"
          },
          "doc": "Purpose: Set the maximum number of approximately maximum-likelihood NNI rounds.\nValue: One integer.\nIf omitted: FastTree derives the regular limit from the number of sequences.\nConditions: Zero turns off these topology moves. The -mllen mode can still optimize branch lengths.\nExample: Pass -mlnni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlnni"
          }
        },
        {
          "id": "ml_accuracy",
          "label": "Likelihood optimization rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-mlacc"
          },
          "doc": "Purpose: Control how thoroughly the five branches are optimized around an NNI.\nValue: One integer.\nIf omitted: The usual level is 1, with extra work for close alternatives.\nConditions: Choose an integer of at least 1. Levels 2 and 3 apply additional optimization.\nExample: Pass -mlacc 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlacc"
          }
        },
        {
          "id": "no_ml",
          "label": "Turn off likelihood refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-noml"
          },
          "doc": "Purpose: Disable maximum-likelihood NNI rounds for a minimum-evolution tree.\nValue: A switch taking no value.\nIf omitted: Likelihood refinement normally runs.\nConditions: With support enabled, this mode reports local minimum-evolution bootstrap support. The separate -nome switch affects minimum-evolution moves.\nExample: Enable -noml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noml"
          }
        },
        {
          "id": "ml_length",
          "label": "Optimize likelihood branch lengths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-mllen"
          },
          "doc": "Purpose: Optimize branch lengths without likelihood NNI topology moves.\nValue: A switch taking no value.\nIf omitted: Normal likelihood refinement can also change topology.\nConditions: Combine with -nome and a chosen starting tree to retain its topology while optimizing lengths.\nExample: Enable -mllen.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mllen"
          }
        },
        {
          "id": "no_me",
          "label": "Skip minimum-evolution refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-nome"
          },
          "doc": "Purpose: Turn off the minimum-evolution NNI and SPR rounds.\nValue: A switch taking no value.\nIf omitted: Minimum-evolution NNI and SPR normally run.\nConditions: Select a starting topology to refine a specified tree.\nExample: Enable -nome.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nome"
          }
        },
        {
          "id": "exact",
          "label": "Legacy exact-posterior spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-exactml"
          },
          "doc": "Purpose: Print the compatibility notice for exact posterior computation.\nValue: A switch taking no value.\nIf omitted: Exact posteriors are already the default.\nConditions: The alias -mlexact gives the same notice. This flag does not undo an earlier approximate-posterior switch.\nExample: Enable -exactml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-exactml"
          }
        },
        {
          "id": "approx",
          "label": "Approximate ancestral posteriors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-approxml"
          },
          "doc": "Purpose: Use the approximate posterior calculation during likelihood work.\nValue: A switch taking no value.\nIf omitted: The exact calculation is used.\nConditions: The equivalent spelling -mlapprox is accepted. This setting concerns the likelihood phase.\nExample: Enable -approxml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-approxml"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "rates",
          "label": "Six fixed GTR rates",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "-gtrrates"
          },
          "doc": "Purpose: Set the AC, AG, AT, CG, CT and GT substitution rates in that order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Rates are handled by the chosen native likelihood model.\nConditions: Pass six separate numbers, each at least 0.00001, for a nucleotide likelihood analysis.\nExample: Pass -gtrrates 1 2 1 1 2 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrrates"
          }
        },
        {
          "id": "frequencies",
          "label": "Four fixed base frequencies",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-gtrfreq"
          },
          "doc": "Purpose: Set stationary frequencies in A, C, G, T order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Use the frequency handling of the selected native likelihood model.\nConditions: Supply four separate numbers, each at least 0.00001. The sum must be within 0.01 of one. The binary renormalizes accepted values.\nExample: Pass -gtrfreq 0.25 0.25 0.25 0.25.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrfreq"
          }
        },
        {
          "id": "lg",
          "label": "LG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-lg"
          },
          "doc": "Purpose: Use the Le–Gascuel amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -lg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lg"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "transition",
          "label": "Custom protein transition matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-trans",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a tab-delimited amino acid transition matrix and stationary frequencies.\nValue: One readable file path.\nIf omitted: The native protein model supplies the transition matrix.\nConditions: Use amino acid order ARNDCQEGHILKMFPSTWYV and an additional * frequency column. The binary rejects use with -nt. The distribution includes wag.mat.\nExample: Pass -trans wag.mat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-trans"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "no_categories",
          "label": "Use one site rate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-nocat"
          },
          "doc": "Purpose: Set the number of rate categories to one.\nValue: A switch taking no value.\nIf omitted: The default is twenty site-rate categories.\nConditions: A one-category run does not generate the multi-category Gamma site-score block.\nExample: Enable -nocat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nocat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "constraint",
          "label": "Constraint alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "-constraints",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Favor splits encoded by columns of a second alignment.\nValue: One readable file path.\nIf omitted: Search proceeds without these topology penalties.\nConditions: Use aligned 0, 1 and gap characters and identifiers matching the main alignment. Constraints may be violated. Inspect the final diagnostic.\nExample: Pass -constraints constraint.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraints"
          }
        },
        {
          "id": "constraint_weight",
          "label": "Constraint penalty",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-constraintWeight"
          },
          "doc": "Purpose: Set the tree-length penalty multiplied by violated constraints.\nValue: One numeric value.\nIf omitted: The default weight is 100.0.\nConditions: The numeric value must be greater than zero. It affects a run supplied with a constraint alignment.\nExample: Pass -constraintWeight 50.0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraintWeight"
          }
        },
        {
          "id": "resamples",
          "label": "Local support resamples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-boot"
          },
          "doc": "Purpose: Set the count of site resamples used for local support estimates.\nValue: One integer.\nIf omitted: The usual count is 1000.\nConditions: A positive count requests support. A count of zero disables it. These local values differ from support over separate input trees.\nExample: Pass -boot 32.",
          "taffish:cli": {
            "origin": "local",
            "short": "-boot"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-seed"
          },
          "doc": "Purpose: Initialize the native random number generator.\nValue: One integer seed.\nIf omitted: The built-in generator initializes its default sequence when needed.\nConditions: A fixed integer can repeat the sampling sequence under the same execution conditions.\nExample: Pass -seed 19.",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "verbose",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Set the integer native verbosity level.\nValue: One integer.\nIf omitted: Normal progress and model information are reported.\nConditions: A higher level emits more internals. Capture stderr when comparing runs.\nExample: Pass -verbose 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "-quiet"
          },
          "doc": "Purpose: Turn off the usual progress and model summaries.\nValue: A switch taking no value.\nIf omitted: The binary normally reports its settings and progress.\nConditions: Errors may still appear on stderr.\nExample: Enable -quiet.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quiet"
          }
        },
        {
          "id": "no_progress",
          "label": "Suppress the progress indicator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-nopr"
          },
          "doc": "Purpose: Turn off the progress indicator alone.\nValue: A switch taking no value.\nIf omitted: The progress indicator is normally available.\nConditions: Other diagnostics, including the model summary, can still appear.\nExample: Enable -nopr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nopr"
          }
        },
        {
          "id": "make_matrix",
          "label": "Write a distance matrix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-makematrix"
          },
          "doc": "Purpose: Print a PHYLIP-style square distance table to stdout.\nValue: A switch taking no value.\nIf omitted: The calculation produces a Newick tree.\nConditions: The matrix bypasses tree inference. Supplying -out still opens or truncates that path and leaves it empty.\nExample: Enable -makematrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-makematrix"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: No separate run log is written.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: Trees go to standard output.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "trees",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named tree files",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.nwk",
              "*/*.nwk",
              "*.tree",
              "*/*.tree",
              "*.tre",
              "*/*.tre"
            ]
          }
        },
        {
          "id": "run_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named run logs",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Feed aligned characters and identifiers over standard input. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Named output collection recognizes .nwk, .tree, .tre and .log at the job root and one non-hidden subdirectory. Retrieve other writable destinations separately. A zero-byte path opened by -out during -makematrix is not matrix data."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "fasttree"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "quote"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "raw"
              },
              {
                "input": "logdist"
              },
              {
                "input": "matrix_prefix"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "nj"
              },
              {
                "input": "bionj"
              },
              {
                "input": "slow"
              },
              {
                "input": "fastest"
              },
              {
                "input": "top"
              },
              {
                "input": "no_top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "no_me"
              },
              {
                "input": "exact"
              },
              {
                "input": "approx"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "categories"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "constraint"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "The alignment count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "The category count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          },
          {
            "key": "positive-ml-accuracy",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "ml_accuracy"
              },
              "value": 1
            },
            "doc": "The optimization accuracy must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ml_accuracy"
              }
            }
          },
          {
            "key": "positive-constraint-weight",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "constraint_weight"
              },
              "value": 0
            },
            "doc": "The constraint penalty must be greater than zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "constraint_weight"
              }
            }
          },
          {
            "key": "pseudocount-value",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pseudo_weight"
              },
              "value": 0
            },
            "doc": "A numeric pseudocount weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pseudo_weight"
              }
            }
          },
          {
            "key": "fraction-close",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "close"
              }
            }
          },
          {
            "key": "fraction-refresh",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "refresh"
              }
            }
          },
          {
            "key": "tuning-with-disabled-lists",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "top_multiplier"
              }
            },
            "doc": "After -notop, explicitly re-enable the multiplier before tuning the lists.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_top"
                  },
                  "value": true
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "tuning-multiplier",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "top_multiplier"
              },
              "value": 0
            },
            "doc": "The multiplier in effect when tuning lists must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "top_multiplier"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "search-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "fastest"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fastest"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The release rejects slow and fastest together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "slow"
              },
              "value": true
            }
          },
          {
            "key": "protein-transition",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "nt"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "nt"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The custom transition matrix is accepted only for protein alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "transition"
              }
            }
          },
          {
            "key": "distance-table-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "no_matrix"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_matrix"
                  },
                  "value": false
                }
              ]
            },
            "doc": "A named distance table cannot be combined with -nomatrix.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_prefix"
              }
            }
          },
          {
            "key": "count-rates",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "rates"
              },
              "min": 6,
              "max": 6
            },
            "doc": "Supply exactly 6 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rates"
              }
            }
          },
          {
            "key": "count-frequencies",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "frequencies"
              },
              "min": 4,
              "max": 4
            },
            "doc": "Supply exactly 4 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frequencies"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "protein",
            "label": "Infer a protein tree",
            "doc": "Read one aligned amino acid dataset and inspect the Newick topology, branch lengths and available local support.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "raw"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "approx"
              },
              {
                "input": "no_support"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "nt"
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
                "doc": "Infer the default JTT tree from six aligned protein sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  }
                ]
              },
              {
                "key": "lg",
                "doc": "Use LG for the protein likelihood calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "wag",
                "doc": "Use WAG for the protein likelihood calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "transition",
                "doc": "Load the release's WAG table as a staged File.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "transition"
                    },
                    "value": {
                      "class": "File",
                      "location": "wag.mat"
                    }
                  }
                ]
              },
              {
                "key": "uncorrected-profile",
                "doc": "Compare using unweighted residue mismatches and approximate posteriors, without local support.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_matrix"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "approx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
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
                              "input": "nt"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nt"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "nucleotide",
            "label": "Infer a nucleotide tree",
            "doc": "Select the nucleotide alphabet for aligned DNA. The default likelihood model is Jukes–Cantor; GTR can estimate or accept fixed parameters.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "no_support"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "quote"
              },
              {
                "input": "quiet"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default nucleotide tree and inspect the tip labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "estimate-gtr",
                "doc": "Use the generalized time-reversible nucleotide model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fixed-gtr",
                "doc": "Pass six AC/AG/AT/CG/CT/GT rates and four A/C/G/T frequencies as individual numbers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": [
                      1,
                      2,
                      1,
                      1,
                      2,
                      1
                    ]
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": [
                      0.25,
                      0.25,
                      0.25,
                      0.25
                    ]
                  }
                ]
              },
              {
                "key": "quote",
                "doc": "Preserve the six sample identifiers containing spaces in the FASTA headings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "quoted.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Suppress ordinary progress and model diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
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
                "key": "verbose",
                "doc": "Increase diagnostic detail while suppressing the progress indicator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_progress"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nt"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "series",
            "label": "Infer one tree per PHYLIP alignment",
            "doc": "Give the alignment count and a file or stream containing that many PHYLIP alignments. Read one Newick tree per line in input order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two interleaved nucleotide alignments in sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "separate-starts",
                "doc": "Read one starting tree per alignment from two.nwk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              },
              {
                "key": "shared-start",
                "doc": "Reuse the first starting topology for both alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "shared_start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-series",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "number"
                      },
                      "value": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "save-tree",
            "label": "Save a named tree and optional log",
            "doc": "Write Newick to the selected path. Use a separate log path to retain the pre-final trees, settings and scores.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gtr"
              },
              {
                "input": "log_name"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the default nucleotide tree as tree.nwk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.nwk"
                  }
                ]
              },
              {
                "key": "with-log",
                "doc": "Write one GTR tree to inferred.nwk and the intermediate records to fit.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "inferred.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "fit.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save-tree",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "gamma-scores",
            "label": "Save tree and site likelihoods",
            "doc": "Request a Gamma likelihood fit with multiple rate categories and a log. The Gamma20 records feed the PAUP-format helper. Sum the unrounded site scores conceptually, allowing for printed rounding.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "verbose"
              },
              {
                "input": "categories"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "no_ml"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the 96 site scores and the GTR tree's Gamma20 log likelihood to run.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "run.log"
                  }
                ]
              },
              {
                "key": "four-categories",
                "doc": "Write Gamma4 records to four.log. The PAUP converter only emits its header for this file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "four.log"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the rescaled tree to gamma.nwk and 20-category records to gamma.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "gamma.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "gamma.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gamma-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gamma"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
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
                              "input": "no_categories"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_categories"
                          },
                          "value": false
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
                              "input": "categories"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "categories"
                          },
                          "value": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ml_length"
                          },
                          "value": true
                        },
                        {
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
                                      "input": "no_ml"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "no_ml"
                                  },
                                  "value": false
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
                                      "input": "ml_nni"
                                    }
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "ml_nni"
                                  },
                                  "value": 0
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "distances",
            "label": "Calculate a pairwise distance matrix",
            "doc": "Return the PHYLIP-style square matrix on stdout. Row order follows the alignment. Leave the tree output path unused to avoid opening an empty file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "number"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "raw"
              },
              {
                "input": "matrix_prefix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the Jukes–Cantor-corrected nucleotide matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Return observed pairwise differences per aligned nucleotide site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Make metric/dna.distances, .inverses and .eigenvalues available at the shared prefix, then request the raw table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_prefix"
                    },
                    "value": "metric/dna"
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Compute the protein distance matrix with the default residue dissimilarities.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-distances",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "distance"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "support",
            "label": "Calculate or suppress local support",
            "doc": "Inspect internal labels on the inferred tree. Positive resample counts use local resampling, while -nosupport removes support labels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request 32 local support resamples using seed 19.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "omit",
                "doc": "Keep the tree and branch lengths while omitting local support labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "minimum-evolution",
                "doc": "Use minimum-evolution bootstrap support with 20 local resamples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_ml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "spr"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "spr_length"
                    },
                    "value": 6
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-support",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "resamples"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_support"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "refine",
            "label": "Refine a chosen starting topology",
            "doc": "Supply a tree with tip names matching the alignment. Select the refinement phases and inspect branch lengths on the result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "shared_start"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Optimize likelihood lengths on the supplied topology by disabling both sets of topology moves.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_me"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_length"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "local-moves",
                "doc": "Start at the reference topology and run two likelihood NNI rounds at accuracy two.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "start"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "shared_start"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "constraints",
            "label": "Favor a specified split",
            "doc": "Supply the aligned 0/1/gap constraint columns and inspect the violation count in diagnostics alongside the tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Support the A/B split encoded by the named constraint alignment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Set the constraint-violation penalty to 50.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "constraint_weight"
                    },
                    "value": 50.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-constraints",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "constraint"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "joining",
            "label": "Adjust tree search and distance heuristics",
            "doc": "Select one joining or refinement strategy for the prepared alignment. Compare the Newick topology and the search summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "nj"
              },
              {
                "input": "top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "slow"
              },
              {
                "input": "no_top"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "exact"
              },
              {
                "input": "logdist"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the fastest search with weighted joins and explicitly disable second-level top hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bionj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fastest"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_second"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow_nni"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_categories"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "top-hits",
                "doc": "Use regular joins with list size 1.2 times the square root of the sequence count, close fraction 0.7 and refresh fraction 0.6.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top_multiplier"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "close"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "refresh"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "exhaustive",
                "doc": "Use exhaustive joins, turn off top-hit lists and weight pseudocounts by 0.7.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo_weight"
                    },
                    "value": 0.7
                  }
                ]
              },
              {
                "key": "unit-pseudocount",
                "doc": "Use the bare pseudocount switch with its native unit weight.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Request the legacy spellings for exact posteriors and log distances and inspect their compatibility messages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "logdist"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joining",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fastest"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "slow"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "top"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pseudo"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pseudo_weight"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "newick",
            "label": "Newick on standard output",
            "doc": "Read one tree per alignment on stdout. Local support labels, when requested, are internal-node proportions. Branch lengths describe inferred distances.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_name"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "named-tree",
            "label": "Named Newick file",
            "doc": "The selected -out file contains one Newick tree per alignment. Check the leaf identifiers and branch lengths in that file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_name"
                  }
                }
              ]
            }
          },
          {
            "key": "distance",
            "label": "Pairwise distance table",
            "doc": "Read the sequence count, then labeled rows of the square PHYLIP-style matrix from stdout. The -out path remains empty in this mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "make_matrix"
              },
              "value": true
            }
          },
          {
            "key": "runlog",
            "label": "Run and likelihood log",
            "doc": "Read the selected -log file. In a 20-category Gamma fit inspect Gamma20LogLk for the tree score and Gamma20 rows for zero-based site indices and log likelihoods.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTree-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log_name"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "All native parser switches are accounted for, including documented alternative spellings. Numeric vector element bounds, rate-frequency sums, alignment and companion-file contents, and runtime path visibility require native checks. Stream and file forms are separate. Explicit aliases use the canonical binding shown. Arbitrary named destinations need separate collection."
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
      "id": "#serial-save-stdin",
      "class": "CommandLineTool",
      "label": "Save named serial tree and log from stdin",
      "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
      "baseCommand": [
        "taf-fasttree",
        "FastTree"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Aligned sequence input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Read aligned FASTA or interleaved PHYLIP on standard input.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: All rows must have equal length and unique identifiers.\nExample: Select dna.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tree",
          "type": "File",
          "label": "Named Newick tree",
          "doc": "The -out file, containing one Newick tree per alignment.",
          "outputBinding": {
            "glob": "$(inputs.tree_name)"
          }
        },
        {
          "id": "log",
          "type": "File",
          "label": "Named run log",
          "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
          "outputBinding": {
            "glob": "$(inputs.log_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read aligned FASTA or interleaved PHYLIP on standard input. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This focused form exposes common model, support, count and likelihood settings. The serial-stdin form documents the other FastTree options."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "gtr"
              },
              {
                "input": "wag"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "named",
            "label": "Return the chosen tree and log files",
            "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the selected finite aligned file on standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "number"
              },
              {
                "input": "categories"
              },
              {
                "input": "wag"
              },
              {
                "input": "no_support"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "result.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "model.trace"
                  }
                ]
              },
              {
                "key": "gamma",
                "doc": "Save the 20-category GTR result and per-site likelihoods using two extension-independent names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "rates.data"
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Fit the WAG protein model without support labels and collect the file paths exactly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "protein.out"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "protein.run"
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two PHYLIP alignments and collect their trees and run records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "pair.results"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "pair.notes"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "tree_name"
                        },
                        {
                          "input": "log_name"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tree",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "tree",
            "label": "Named Newick tree",
            "doc": "The -out file, containing one Newick tree per alignment.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Named run log",
            "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The scenario collects two named products using the supplied literal relative output paths. Preserve separate paths for stdout, stderr, inputs, tree and log. The full native option set is available in the corresponding general tree form."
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
      "id": "#mp-help",
      "class": "CommandLineTool",
      "label": "Read common FastTreeMP options",
      "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP",
        "-help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read release, build and usage information on stderr.",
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
          "doc": "Native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read release, build and usage information on stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read common FastTreeMP options",
            "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the native release's help text on stderr. The explicit program name selects its executable.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-help/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read release, build and usage information on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-help/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#mp-expert",
      "class": "CommandLineTool",
      "label": "Read expert FastTreeMP options",
      "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP",
        "-expert"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Native help leaves stdout empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read release, build and usage information on stderr.",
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
          "doc": "Native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read release, build and usage information on stderr."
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
          "date": "2026-12-02",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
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
            "label": "Read expert FastTreeMP options",
            "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Display the native release's expert text on stderr. The explicit program name selects its executable.",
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
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read release, build and usage information on stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr"
            ]
          }
        ],
        "coverage": {
          "rules": "complete",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "This fixed query has no command operands. Its output and error streams are captured."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#mp-file",
      "class": "CommandLineTool",
      "label": "OpenMP tree or distance matrix from a file",
      "doc": "Supply the alignment as the last positional file after all options. Use the explicit program name; a bare leading filename selects container command mode. Use aligned equal-length rows and unique identifiers. The default alphabet is protein. PHYLIP continuation lines use the same identifiers or an indented sequence block. This is the OpenMP build. Its runtime thread count is controlled by OMP_NUM_THREADS in the container environment. The release banner reports the active count.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Aligned sequence file",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the multiple sequence alignment from this file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use aligned protein or nucleotide FASTA, or interleaved PHYLIP. For multiple datasets select the PHYLIP series task.\nExample: Select protein.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "quote",
          "label": "Quote FASTA identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-quote"
          },
          "doc": "Purpose: Preserve spaces and Newick punctuation in FASTA identifiers and quote them in the tree.\nValue: A switch taking no value.\nIf omitted: The ordinary FASTA name delimiters apply.\nConditions: Use unique FASTA names without a single quote. This option concerns names inside the alignment.\nExample: Enable -quote.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quote"
          }
        },
        {
          "id": "start",
          "label": "Starting trees",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-intree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a starting topology for each input alignment.\nValue: One readable file path.\nIf omitted: FastTree constructs starting trees from the alignment.\nConditions: Match tip names. With -n, supply one tree per alignment. Starting branch lengths are ignored.\nExample: Pass -intree two.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree"
          }
        },
        {
          "id": "shared_start",
          "label": "Reuse a starting tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-intree1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one starting topology for every alignment.\nValue: One readable file path.\nIf omitted: No common starting topology is imposed.\nConditions: Supply one Newick tree with matching tip names. Choose this form when bootstrap alignments share a starting tree.\nExample: Pass -intree1 reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree1"
          }
        },
        {
          "id": "raw",
          "label": "Raw pairwise distances",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-rawdist"
          },
          "doc": "Purpose: Turn off the log correction in minimum-evolution distances and in printed distance matrices.\nValue: A switch taking no value.\nIf omitted: Protein distances are corrected. Nucleotide distances use the Jukes–Cantor correction.\nConditions: For ungapped nucleotides with ordinary scoring, the raw distance is the fraction of differing columns.\nExample: Enable -rawdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rawdist"
          }
        },
        {
          "id": "logdist",
          "label": "Legacy distance spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-logdist"
          },
          "doc": "Purpose: Recognize the historical log-distance option and emit its compatibility message.\nValue: A switch taking no value.\nIf omitted: Log correction already applies unless disabled.\nConditions: This spelling prints a warning. It does not reverse an earlier -rawdist.\nExample: Enable -logdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-logdist"
          }
        },
        {
          "id": "matrix_prefix",
          "label": "Distance table prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-matrix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load the three files obtained by appending .distances, .inverses and .eigenvalues to a common path.\nValue: One runtime-visible path.\nIf omitted: Protein distances use the supplied BLOSUM45-derived matrix. Ordinary nucleotide input uses its native distances.\nConditions: Provide a prefix visible in the runtime, without an extension. A CWL string does not stage these three files. Their coded order, symmetry and eigensystem must agree.\nExample: Pass -matrix metric/dna.",
          "taffish:cli": {
            "origin": "local",
            "short": "-matrix"
          }
        },
        {
          "id": "no_matrix",
          "label": "Disable distance table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-nomatrix"
          },
          "doc": "Purpose: Compare sequence characters without the amino acid dissimilarity matrix.\nValue: A switch taking no value.\nIf omitted: Protein minimum-evolution distances use the built-in BLOSUM45-derived table.\nConditions: The release rejects a simultaneous custom -matrix prefix. This setting concerns distances, independently of the likelihood transition matrix.\nExample: Enable -nomatrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nomatrix"
          }
        },
        {
          "id": "pseudo",
          "label": "Use unit pseudocount weight",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Estimate distances for pairs with little overlapping alignment using the unit weight.\nValue: A switch taking no value.\nIf omitted: The default pseudocount weight is zero.\nConditions: The flag alone uses 1.0. For a different weight use the numeric form.\nExample: Enable -pseudo.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "pseudo_weight",
          "label": "Pseudocount weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Set the numeric contribution used for poorly overlapping sequences.\nValue: One numeric value.\nIf omitted: Without either pseudocount field the weight is zero.\nConditions: The native parser consumes a nonnegative numeric token beginning with a digit. Zero disables the contribution.\nExample: Pass -pseudo 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "nj",
          "label": "Unweighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-nj"
          },
          "doc": "Purpose: Select regular unweighted neighbor joins.\nValue: A switch taking no value.\nIf omitted: Regular neighbor joining is the default.\nConditions: This choice affects the joining procedure.\nExample: Enable -nj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nj"
          }
        },
        {
          "id": "bionj",
          "label": "Weighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-bionj"
          },
          "doc": "Purpose: Apply BIONJ-style weighting to joins and nearest-neighbor rearrangements.\nValue: A switch taking no value.\nIf omitted: Unweighted joins are used.\nConditions: Select it when weighted joins are intended.\nExample: Enable -bionj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-bionj"
          }
        },
        {
          "id": "slow",
          "label": "Exhaustive joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-slow"
          },
          "doc": "Purpose: Compare candidate joins exhaustively.\nValue: A switch taking no value.\nIf omitted: The normal visible-set and top-hit heuristics are used.\nConditions: The binary rejects combining -slow and -fastest.\nExample: Enable -slow.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slow"
          }
        },
        {
          "id": "fastest",
          "label": "Fastest joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-fastest"
          },
          "doc": "Purpose: Search the visible candidates and update out-distances lazily.\nValue: A switch taking no value.\nIf omitted: The normal joining search is used.\nConditions: Enables second-level top hits and changes the refresh fraction to 0.5. A later -no2nd or -refresh can override its corresponding setting.\nExample: Enable -fastest.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fastest"
          }
        },
        {
          "id": "top",
          "label": "Enable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-top"
          },
          "doc": "Purpose: Re-enable lists of promising join partners.\nValue: A switch taking no value.\nIf omitted: Top-hit lists are enabled by default.\nConditions: An active multiplier governs list size. Use -topm to give an explicit multiplier.\nExample: Enable -top.",
          "taffish:cli": {
            "origin": "local",
            "short": "-top"
          }
        },
        {
          "id": "no_top",
          "label": "Disable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-notop"
          },
          "doc": "Purpose: Set the top-hit multiplier to zero and compare partners without those lists.\nValue: A switch taking no value.\nIf omitted: The list multiplier starts at 1.0.\nConditions: A positive later -topm can re-enable the lists.\nExample: Enable -notop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-notop"
          }
        },
        {
          "id": "top_multiplier",
          "label": "Top-hit list multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-topm"
          },
          "doc": "Purpose: Scale the target list size by the square root of the number of sequences.\nValue: One numeric value.\nIf omitted: The multiplier is 1.0.\nConditions: Use a positive value when setting -close or -refresh. Zero disables list use.\nExample: Pass -topm 1.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-topm"
          }
        },
        {
          "id": "close",
          "label": "Close-neighbor fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-close"
          },
          "doc": "Purpose: Set the distance fraction used to identify a close neighbor for top-hit estimation.\nValue: One numeric value.\nIf omitted: The release chooses its normal close-neighbor heuristic.\nConditions: The fraction must be strictly between zero and one and the list multiplier must be positive.\nExample: Pass -close 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-close"
          }
        },
        {
          "id": "refresh",
          "label": "Top-hit refresh fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-refresh"
          },
          "doc": "Purpose: Refresh a join's list when its usable fraction falls below this value.\nValue: One numeric value.\nIf omitted: The initial fraction is 0.8. The -fastest switch sets it to 0.5.\nConditions: Supply a fraction strictly between zero and one with active top-hit lists.\nExample: Pass -refresh 0.6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-refresh"
          }
        },
        {
          "id": "second",
          "label": "Second-level top hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-2nd"
          },
          "doc": "Purpose: Enable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The ordinary search starts with this heuristic disabled.\nConditions: The fastest search already enables it.\nExample: Enable -2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2nd"
          }
        },
        {
          "id": "no_second",
          "label": "Disable second-level lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-no2nd"
          },
          "doc": "Purpose: Disable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The normal search leaves it disabled. Fastest mode enables it.\nConditions: Place after -fastest to use the fastest search without second-level lists.\nExample: Enable -no2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-no2nd"
          }
        },
        {
          "id": "slow_nni",
          "label": "Thorough rearrangement search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-slownni"
          },
          "doc": "Purpose: Turn off the heuristic that skips apparently constant subtrees during NNI refinement.\nValue: A switch taking no value.\nIf omitted: FastTree uses the fast NNI heuristic.\nConditions: This affects minimum-evolution and likelihood refinement when their rounds are active.\nExample: Enable -slownni.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slownni"
          }
        },
        {
          "id": "nni",
          "label": "Minimum-evolution NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-nni"
          },
          "doc": "Purpose: Set the number of minimum-evolution nearest-neighbor interchange rounds.\nValue: One integer.\nIf omitted: The release derives the normal round limit from sequence count.\nConditions: Setting zero also clears the current SPR round count. An explicit later -spr can set it again.\nExample: Pass -nni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nni"
          }
        },
        {
          "id": "spr",
          "label": "Subtree pruning rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-spr"
          },
          "doc": "Purpose: Set the number of minimum-evolution subtree-prune-regraft rounds.\nValue: One integer.\nIf omitted: The normal starting value is two rounds.\nConditions: The selected topology-refinement mode can turn these rounds off.\nExample: Pass -spr 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-spr"
          }
        },
        {
          "id": "spr_length",
          "label": "Maximum SPR move length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-sprlength"
          },
          "doc": "Purpose: Limit the distance a subtree can move in an SPR round.\nValue: One integer.\nIf omitted: The default maximum move length is 10.\nConditions: This applies when SPR rounds run.\nExample: Pass -sprlength 6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sprlength"
          }
        },
        {
          "id": "ml_nni",
          "label": "Likelihood NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-mlnni"
          },
          "doc": "Purpose: Set the maximum number of approximately maximum-likelihood NNI rounds.\nValue: One integer.\nIf omitted: FastTree derives the regular limit from the number of sequences.\nConditions: Zero turns off these topology moves. The -mllen mode can still optimize branch lengths.\nExample: Pass -mlnni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlnni"
          }
        },
        {
          "id": "ml_accuracy",
          "label": "Likelihood optimization rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-mlacc"
          },
          "doc": "Purpose: Control how thoroughly the five branches are optimized around an NNI.\nValue: One integer.\nIf omitted: The usual level is 1, with extra work for close alternatives.\nConditions: Choose an integer of at least 1. Levels 2 and 3 apply additional optimization.\nExample: Pass -mlacc 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlacc"
          }
        },
        {
          "id": "no_ml",
          "label": "Turn off likelihood refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-noml"
          },
          "doc": "Purpose: Disable maximum-likelihood NNI rounds for a minimum-evolution tree.\nValue: A switch taking no value.\nIf omitted: Likelihood refinement normally runs.\nConditions: With support enabled, this mode reports local minimum-evolution bootstrap support. The separate -nome switch affects minimum-evolution moves.\nExample: Enable -noml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noml"
          }
        },
        {
          "id": "ml_length",
          "label": "Optimize likelihood branch lengths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-mllen"
          },
          "doc": "Purpose: Optimize branch lengths without likelihood NNI topology moves.\nValue: A switch taking no value.\nIf omitted: Normal likelihood refinement can also change topology.\nConditions: Combine with -nome and a chosen starting tree to retain its topology while optimizing lengths.\nExample: Enable -mllen.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mllen"
          }
        },
        {
          "id": "no_me",
          "label": "Skip minimum-evolution refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-nome"
          },
          "doc": "Purpose: Turn off the minimum-evolution NNI and SPR rounds.\nValue: A switch taking no value.\nIf omitted: Minimum-evolution NNI and SPR normally run.\nConditions: Select a starting topology to refine a specified tree.\nExample: Enable -nome.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nome"
          }
        },
        {
          "id": "exact",
          "label": "Legacy exact-posterior spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-exactml"
          },
          "doc": "Purpose: Print the compatibility notice for exact posterior computation.\nValue: A switch taking no value.\nIf omitted: Exact posteriors are already the default.\nConditions: The alias -mlexact gives the same notice. This flag does not undo an earlier approximate-posterior switch.\nExample: Enable -exactml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-exactml"
          }
        },
        {
          "id": "approx",
          "label": "Approximate ancestral posteriors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-approxml"
          },
          "doc": "Purpose: Use the approximate posterior calculation during likelihood work.\nValue: A switch taking no value.\nIf omitted: The exact calculation is used.\nConditions: The equivalent spelling -mlapprox is accepted. This setting concerns the likelihood phase.\nExample: Enable -approxml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-approxml"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "rates",
          "label": "Six fixed GTR rates",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "-gtrrates"
          },
          "doc": "Purpose: Set the AC, AG, AT, CG, CT and GT substitution rates in that order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Rates are handled by the chosen native likelihood model.\nConditions: Pass six separate numbers, each at least 0.00001, for a nucleotide likelihood analysis.\nExample: Pass -gtrrates 1 2 1 1 2 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrrates"
          }
        },
        {
          "id": "frequencies",
          "label": "Four fixed base frequencies",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-gtrfreq"
          },
          "doc": "Purpose: Set stationary frequencies in A, C, G, T order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Use the frequency handling of the selected native likelihood model.\nConditions: Supply four separate numbers, each at least 0.00001. The sum must be within 0.01 of one. The binary renormalizes accepted values.\nExample: Pass -gtrfreq 0.25 0.25 0.25 0.25.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrfreq"
          }
        },
        {
          "id": "lg",
          "label": "LG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-lg"
          },
          "doc": "Purpose: Use the Le–Gascuel amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -lg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lg"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "transition",
          "label": "Custom protein transition matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-trans",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a tab-delimited amino acid transition matrix and stationary frequencies.\nValue: One readable file path.\nIf omitted: The native protein model supplies the transition matrix.\nConditions: Use amino acid order ARNDCQEGHILKMFPSTWYV and an additional * frequency column. The binary rejects use with -nt. The distribution includes wag.mat.\nExample: Pass -trans wag.mat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-trans"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "no_categories",
          "label": "Use one site rate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-nocat"
          },
          "doc": "Purpose: Set the number of rate categories to one.\nValue: A switch taking no value.\nIf omitted: The default is twenty site-rate categories.\nConditions: A one-category run does not generate the multi-category Gamma site-score block.\nExample: Enable -nocat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nocat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "constraint",
          "label": "Constraint alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "-constraints",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Favor splits encoded by columns of a second alignment.\nValue: One readable file path.\nIf omitted: Search proceeds without these topology penalties.\nConditions: Use aligned 0, 1 and gap characters and identifiers matching the main alignment. Constraints may be violated. Inspect the final diagnostic.\nExample: Pass -constraints constraint.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraints"
          }
        },
        {
          "id": "constraint_weight",
          "label": "Constraint penalty",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-constraintWeight"
          },
          "doc": "Purpose: Set the tree-length penalty multiplied by violated constraints.\nValue: One numeric value.\nIf omitted: The default weight is 100.0.\nConditions: The numeric value must be greater than zero. It affects a run supplied with a constraint alignment.\nExample: Pass -constraintWeight 50.0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraintWeight"
          }
        },
        {
          "id": "resamples",
          "label": "Local support resamples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-boot"
          },
          "doc": "Purpose: Set the count of site resamples used for local support estimates.\nValue: One integer.\nIf omitted: The usual count is 1000.\nConditions: A positive count requests support. A count of zero disables it. These local values differ from support over separate input trees.\nExample: Pass -boot 32.",
          "taffish:cli": {
            "origin": "local",
            "short": "-boot"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-seed"
          },
          "doc": "Purpose: Initialize the native random number generator.\nValue: One integer seed.\nIf omitted: The built-in generator initializes its default sequence when needed.\nConditions: A fixed integer can repeat the sampling sequence under the same execution conditions.\nExample: Pass -seed 19.",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "verbose",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Set the integer native verbosity level.\nValue: One integer.\nIf omitted: Normal progress and model information are reported.\nConditions: A higher level emits more internals. Capture stderr when comparing runs.\nExample: Pass -verbose 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "-quiet"
          },
          "doc": "Purpose: Turn off the usual progress and model summaries.\nValue: A switch taking no value.\nIf omitted: The binary normally reports its settings and progress.\nConditions: Errors may still appear on stderr.\nExample: Enable -quiet.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quiet"
          }
        },
        {
          "id": "no_progress",
          "label": "Suppress the progress indicator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-nopr"
          },
          "doc": "Purpose: Turn off the progress indicator alone.\nValue: A switch taking no value.\nIf omitted: The progress indicator is normally available.\nConditions: Other diagnostics, including the model summary, can still appear.\nExample: Enable -nopr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nopr"
          }
        },
        {
          "id": "make_matrix",
          "label": "Write a distance matrix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-makematrix"
          },
          "doc": "Purpose: Print a PHYLIP-style square distance table to stdout.\nValue: A switch taking no value.\nIf omitted: The calculation produces a Newick tree.\nConditions: The matrix bypasses tree inference. Supplying -out still opens or truncates that path and leaves it empty.\nExample: Enable -makematrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-makematrix"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: No separate run log is written.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: Trees go to standard output.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "trees",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named tree files",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.nwk",
              "*/*.nwk",
              "*.tree",
              "*/*.tree",
              "*.tre",
              "*/*.tre"
            ]
          }
        },
        {
          "id": "run_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named run logs",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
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
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Named output collection recognizes .nwk, .tree, .tre and .log at the job root and one non-hidden subdirectory. Retrieve other writable destinations separately. A zero-byte path opened by -out during -makematrix is not matrix data."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "fasttreeMP"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "quote"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "raw"
              },
              {
                "input": "logdist"
              },
              {
                "input": "matrix_prefix"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "nj"
              },
              {
                "input": "bionj"
              },
              {
                "input": "slow"
              },
              {
                "input": "fastest"
              },
              {
                "input": "top"
              },
              {
                "input": "no_top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "no_me"
              },
              {
                "input": "exact"
              },
              {
                "input": "approx"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "categories"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "constraint"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "The alignment count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "The category count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          },
          {
            "key": "positive-ml-accuracy",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "ml_accuracy"
              },
              "value": 1
            },
            "doc": "The optimization accuracy must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ml_accuracy"
              }
            }
          },
          {
            "key": "positive-constraint-weight",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "constraint_weight"
              },
              "value": 0
            },
            "doc": "The constraint penalty must be greater than zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "constraint_weight"
              }
            }
          },
          {
            "key": "pseudocount-value",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pseudo_weight"
              },
              "value": 0
            },
            "doc": "A numeric pseudocount weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pseudo_weight"
              }
            }
          },
          {
            "key": "fraction-close",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "close"
              }
            }
          },
          {
            "key": "fraction-refresh",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "refresh"
              }
            }
          },
          {
            "key": "tuning-with-disabled-lists",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "top_multiplier"
              }
            },
            "doc": "After -notop, explicitly re-enable the multiplier before tuning the lists.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_top"
                  },
                  "value": true
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "tuning-multiplier",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "top_multiplier"
              },
              "value": 0
            },
            "doc": "The multiplier in effect when tuning lists must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "top_multiplier"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "search-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "fastest"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fastest"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The release rejects slow and fastest together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "slow"
              },
              "value": true
            }
          },
          {
            "key": "protein-transition",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "nt"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "nt"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The custom transition matrix is accepted only for protein alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "transition"
              }
            }
          },
          {
            "key": "distance-table-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "no_matrix"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_matrix"
                  },
                  "value": false
                }
              ]
            },
            "doc": "A named distance table cannot be combined with -nomatrix.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_prefix"
              }
            }
          },
          {
            "key": "count-rates",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "rates"
              },
              "min": 6,
              "max": 6
            },
            "doc": "Supply exactly 6 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rates"
              }
            }
          },
          {
            "key": "count-frequencies",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "frequencies"
              },
              "min": 4,
              "max": 4
            },
            "doc": "Supply exactly 4 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frequencies"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "protein",
            "label": "Infer a protein tree",
            "doc": "Read one aligned amino acid dataset and inspect the Newick topology, branch lengths and available local support.",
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
                "input": "raw"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "approx"
              },
              {
                "input": "no_support"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "nt"
              }
            ],
            "common": [
              {
                "input": "alignment"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default JTT tree from six aligned protein sequences.",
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
                      "location": "protein.fa"
                    }
                  }
                ]
              },
              {
                "key": "lg",
                "doc": "Use LG for the protein likelihood calculation.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "wag",
                "doc": "Use WAG for the protein likelihood calculation.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "transition",
                "doc": "Load the release's WAG table as a staged File.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "transition"
                    },
                    "value": {
                      "class": "File",
                      "location": "wag.mat"
                    }
                  }
                ]
              },
              {
                "key": "uncorrected-profile",
                "doc": "Compare using unweighted residue mismatches and approximate posteriors, without local support.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_matrix"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "approx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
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
                              "input": "nt"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nt"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "nucleotide",
            "label": "Infer a nucleotide tree",
            "doc": "Select the nucleotide alphabet for aligned DNA. The default likelihood model is Jukes–Cantor; GTR can estimate or accept fixed parameters.",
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
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "no_support"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "quote"
              },
              {
                "input": "quiet"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default nucleotide tree and inspect the tip labels.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "estimate-gtr",
                "doc": "Use the generalized time-reversible nucleotide model.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fixed-gtr",
                "doc": "Pass six AC/AG/AT/CG/CT/GT rates and four A/C/G/T frequencies as individual numbers.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": [
                      1,
                      2,
                      1,
                      1,
                      2,
                      1
                    ]
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": [
                      0.25,
                      0.25,
                      0.25,
                      0.25
                    ]
                  }
                ]
              },
              {
                "key": "quote",
                "doc": "Preserve the six sample identifiers containing spaces in the FASTA headings.",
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
                      "location": "quoted.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Suppress ordinary progress and model diagnostics.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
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
                "key": "verbose",
                "doc": "Increase diagnostic detail while suppressing the progress indicator.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_progress"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nt"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "series",
            "label": "Infer one tree per PHYLIP alignment",
            "doc": "Give the alignment count and a file or stream containing that many PHYLIP alignments. Read one Newick tree per line in input order.",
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two interleaved nucleotide alignments in sequence.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "separate-starts",
                "doc": "Read one starting tree per alignment from two.nwk.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              },
              {
                "key": "shared-start",
                "doc": "Reuse the first starting topology for both alignments.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "shared_start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-series",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "number"
                      },
                      "value": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "save-tree",
            "label": "Save a named tree and optional log",
            "doc": "Write Newick to the selected path. Use a separate log path to retain the pre-final trees, settings and scores.",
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
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gtr"
              },
              {
                "input": "log_name"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the default nucleotide tree as tree.nwk.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.nwk"
                  }
                ]
              },
              {
                "key": "with-log",
                "doc": "Write one GTR tree to inferred.nwk and the intermediate records to fit.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "inferred.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "fit.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save-tree",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "gamma-scores",
            "label": "Save tree and site likelihoods",
            "doc": "Request a Gamma likelihood fit with multiple rate categories and a log. The Gamma20 records feed the PAUP-format helper. Sum the unrounded site scores conceptually, allowing for printed rounding.",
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
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "verbose"
              },
              {
                "input": "categories"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "no_ml"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the 96 site scores and the GTR tree's Gamma20 log likelihood to run.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "run.log"
                  }
                ]
              },
              {
                "key": "four-categories",
                "doc": "Write Gamma4 records to four.log. The PAUP converter only emits its header for this file.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "four.log"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the rescaled tree to gamma.nwk and 20-category records to gamma.log.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "gamma.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "gamma.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gamma-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gamma"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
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
                              "input": "no_categories"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_categories"
                          },
                          "value": false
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
                              "input": "categories"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "categories"
                          },
                          "value": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ml_length"
                          },
                          "value": true
                        },
                        {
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
                                      "input": "no_ml"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "no_ml"
                                  },
                                  "value": false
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
                                      "input": "ml_nni"
                                    }
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "ml_nni"
                                  },
                                  "value": 0
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "distances",
            "label": "Calculate a pairwise distance matrix",
            "doc": "Return the PHYLIP-style square matrix on stdout. Row order follows the alignment. Leave the tree output path unused to avoid opening an empty file.",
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
                "input": "nt"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "number"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "raw"
              },
              {
                "input": "matrix_prefix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the Jukes–Cantor-corrected nucleotide matrix.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Return observed pairwise differences per aligned nucleotide site.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Make metric/dna.distances, .inverses and .eigenvalues available at the shared prefix, then request the raw table.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_prefix"
                    },
                    "value": "metric/dna"
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Compute the protein distance matrix with the default residue dissimilarities.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-distances",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "distance"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "support",
            "label": "Calculate or suppress local support",
            "doc": "Inspect internal labels on the inferred tree. Positive resample counts use local resampling, while -nosupport removes support labels.",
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
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request 32 local support resamples using seed 19.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "omit",
                "doc": "Keep the tree and branch lengths while omitting local support labels.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "minimum-evolution",
                "doc": "Use minimum-evolution bootstrap support with 20 local resamples.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_ml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "spr"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "spr_length"
                    },
                    "value": 6
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-support",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "resamples"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_support"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "refine",
            "label": "Refine a chosen starting topology",
            "doc": "Supply a tree with tip names matching the alignment. Select the refinement phases and inspect branch lengths on the result.",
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
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "shared_start"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Optimize likelihood lengths on the supplied topology by disabling both sets of topology moves.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_me"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_length"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "local-moves",
                "doc": "Start at the reference topology and run two likelihood NNI rounds at accuracy two.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "start"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "shared_start"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "constraints",
            "label": "Favor a specified split",
            "doc": "Supply the aligned 0/1/gap constraint columns and inspect the violation count in diagnostics alongside the tree.",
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
                "input": "nt"
              },
              {
                "input": "constraint"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Support the A/B split encoded by the named constraint alignment.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Set the constraint-violation penalty to 50.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "constraint_weight"
                    },
                    "value": 50.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-constraints",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "constraint"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "joining",
            "label": "Adjust tree search and distance heuristics",
            "doc": "Select one joining or refinement strategy for the prepared alignment. Compare the Newick topology and the search summary.",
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
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "nj"
              },
              {
                "input": "top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "slow"
              },
              {
                "input": "no_top"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "exact"
              },
              {
                "input": "logdist"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the fastest search with weighted joins and explicitly disable second-level top hits.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bionj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fastest"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_second"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow_nni"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_categories"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "top-hits",
                "doc": "Use regular joins with list size 1.2 times the square root of the sequence count, close fraction 0.7 and refresh fraction 0.6.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top_multiplier"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "close"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "refresh"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "exhaustive",
                "doc": "Use exhaustive joins, turn off top-hit lists and weight pseudocounts by 0.7.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo_weight"
                    },
                    "value": 0.7
                  }
                ]
              },
              {
                "key": "unit-pseudocount",
                "doc": "Use the bare pseudocount switch with its native unit weight.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Request the legacy spellings for exact posteriors and log distances and inspect their compatibility messages.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "logdist"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joining",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fastest"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "slow"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "top"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pseudo"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pseudo_weight"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "newick",
            "label": "Newick on standard output",
            "doc": "Read one tree per alignment on stdout. Local support labels, when requested, are internal-node proportions. Branch lengths describe inferred distances.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_name"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "named-tree",
            "label": "Named Newick file",
            "doc": "The selected -out file contains one Newick tree per alignment. Check the leaf identifiers and branch lengths in that file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_name"
                  }
                }
              ]
            }
          },
          {
            "key": "distance",
            "label": "Pairwise distance table",
            "doc": "Read the sequence count, then labeled rows of the square PHYLIP-style matrix from stdout. The -out path remains empty in this mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "make_matrix"
              },
              "value": true
            }
          },
          {
            "key": "runlog",
            "label": "Run and likelihood log",
            "doc": "Read the selected -log file. In a 20-category Gamma fit inspect Gamma20LogLk for the tree score and Gamma20 rows for zero-based site indices and log likelihoods.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log_name"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "All native parser switches are accounted for, including documented alternative spellings. Numeric vector element bounds, rate-frequency sums, alignment and companion-file contents, and runtime path visibility require native checks. Stream and file forms are separate. Explicit aliases use the canonical binding shown. Arbitrary named destinations need separate collection."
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
      "id": "#mp-save-file",
      "class": "CommandLineTool",
      "label": "Save named OpenMP tree and log from an alignment file",
      "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP"
      ],
      "inputs": [
        {
          "id": "alignment",
          "label": "Aligned sequence input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 300,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read aligned FASTA or interleaved PHYLIP from this positional file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: All rows must have equal length and unique identifiers.\nExample: Select dna.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tree",
          "type": "File",
          "label": "Named Newick tree",
          "doc": "The -out file, containing one Newick tree per alignment.",
          "outputBinding": {
            "glob": "$(inputs.tree_name)"
          }
        },
        {
          "id": "log",
          "type": "File",
          "label": "Named run log",
          "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
          "outputBinding": {
            "glob": "$(inputs.log_name)"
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
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This focused form exposes common model, support, count and likelihood settings. The mp-file form documents the other FastTree options."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "gtr"
              },
              {
                "input": "wag"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "named",
            "label": "Return the chosen tree and log files",
            "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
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
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "number"
              },
              {
                "input": "categories"
              },
              {
                "input": "wag"
              },
              {
                "input": "no_support"
              }
            ],
            "common": [
              {
                "input": "alignment"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "result.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "model.trace"
                  }
                ]
              },
              {
                "key": "gamma",
                "doc": "Save the 20-category GTR result and per-site likelihoods using two extension-independent names.",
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
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "rates.data"
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Fit the WAG protein model without support labels and collect the file paths exactly.",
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
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "protein.out"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "protein.run"
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two PHYLIP alignments and collect their trees and run records.",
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
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "pair.results"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "pair.notes"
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
                      "op": "defined",
                      "ref": {
                        "input": "alignment"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "tree_name"
                        },
                        {
                          "input": "log_name"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tree",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "tree",
            "label": "Named Newick tree",
            "doc": "The -out file, containing one Newick tree per alignment.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Named run log",
            "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The scenario collects two named products using the supplied literal relative output paths. Preserve separate paths for stdout, stderr, inputs, tree and log. The full native option set is available in the corresponding general tree form."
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
      "id": "#mp-stdin",
      "class": "CommandLineTool",
      "label": "OpenMP tree or distance matrix from stdin",
      "doc": "Read one finite aligned FASTA or interleaved PHYLIP from standard input. A shell user can also pipe an alignment to taf-fasttree FastTreeMP. Use aligned equal-length rows and unique identifiers. The default alphabet is protein. PHYLIP continuation lines use the same identifiers or an indented sequence block. This is the OpenMP build. Its runtime thread count is controlled by OMP_NUM_THREADS in the container environment. The release banner reports the active count.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Aligned data for stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Feed aligned characters and identifiers over standard input.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use aligned protein or nucleotide FASTA, or interleaved PHYLIP. For multiple datasets select the PHYLIP series task.\nExample: Select protein.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "quote",
          "label": "Quote FASTA identifiers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "-quote"
          },
          "doc": "Purpose: Preserve spaces and Newick punctuation in FASTA identifiers and quote them in the tree.\nValue: A switch taking no value.\nIf omitted: The ordinary FASTA name delimiters apply.\nConditions: Use unique FASTA names without a single quote. This option concerns names inside the alignment.\nExample: Enable -quote.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quote"
          }
        },
        {
          "id": "start",
          "label": "Starting trees",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "-intree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a starting topology for each input alignment.\nValue: One readable file path.\nIf omitted: FastTree constructs starting trees from the alignment.\nConditions: Match tip names. With -n, supply one tree per alignment. Starting branch lengths are ignored.\nExample: Pass -intree two.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree"
          }
        },
        {
          "id": "shared_start",
          "label": "Reuse a starting tree",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "-intree1",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use one starting topology for every alignment.\nValue: One readable file path.\nIf omitted: No common starting topology is imposed.\nConditions: Supply one Newick tree with matching tip names. Choose this form when bootstrap alignments share a starting tree.\nExample: Pass -intree1 reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-intree1"
          }
        },
        {
          "id": "raw",
          "label": "Raw pairwise distances",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "-rawdist"
          },
          "doc": "Purpose: Turn off the log correction in minimum-evolution distances and in printed distance matrices.\nValue: A switch taking no value.\nIf omitted: Protein distances are corrected. Nucleotide distances use the Jukes–Cantor correction.\nConditions: For ungapped nucleotides with ordinary scoring, the raw distance is the fraction of differing columns.\nExample: Enable -rawdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-rawdist"
          }
        },
        {
          "id": "logdist",
          "label": "Legacy distance spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-logdist"
          },
          "doc": "Purpose: Recognize the historical log-distance option and emit its compatibility message.\nValue: A switch taking no value.\nIf omitted: Log correction already applies unless disabled.\nConditions: This spelling prints a warning. It does not reverse an earlier -rawdist.\nExample: Enable -logdist.",
          "taffish:cli": {
            "origin": "local",
            "short": "-logdist"
          }
        },
        {
          "id": "matrix_prefix",
          "label": "Distance table prefix",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 8,
            "prefix": "-matrix",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Load the three files obtained by appending .distances, .inverses and .eigenvalues to a common path.\nValue: One runtime-visible path.\nIf omitted: Protein distances use the supplied BLOSUM45-derived matrix. Ordinary nucleotide input uses its native distances.\nConditions: Provide a prefix visible in the runtime, without an extension. A CWL string does not stage these three files. Their coded order, symmetry and eigensystem must agree.\nExample: Pass -matrix metric/dna.",
          "taffish:cli": {
            "origin": "local",
            "short": "-matrix"
          }
        },
        {
          "id": "no_matrix",
          "label": "Disable distance table",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-nomatrix"
          },
          "doc": "Purpose: Compare sequence characters without the amino acid dissimilarity matrix.\nValue: A switch taking no value.\nIf omitted: Protein minimum-evolution distances use the built-in BLOSUM45-derived table.\nConditions: The release rejects a simultaneous custom -matrix prefix. This setting concerns distances, independently of the likelihood transition matrix.\nExample: Enable -nomatrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nomatrix"
          }
        },
        {
          "id": "pseudo",
          "label": "Use unit pseudocount weight",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Estimate distances for pairs with little overlapping alignment using the unit weight.\nValue: A switch taking no value.\nIf omitted: The default pseudocount weight is zero.\nConditions: The flag alone uses 1.0. For a different weight use the numeric form.\nExample: Enable -pseudo.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "pseudo_weight",
          "label": "Pseudocount weight",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-pseudo"
          },
          "doc": "Purpose: Set the numeric contribution used for poorly overlapping sequences.\nValue: One numeric value.\nIf omitted: Without either pseudocount field the weight is zero.\nConditions: The native parser consumes a nonnegative numeric token beginning with a digit. Zero disables the contribution.\nExample: Pass -pseudo 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-pseudo"
          }
        },
        {
          "id": "nj",
          "label": "Unweighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-nj"
          },
          "doc": "Purpose: Select regular unweighted neighbor joins.\nValue: A switch taking no value.\nIf omitted: Regular neighbor joining is the default.\nConditions: This choice affects the joining procedure.\nExample: Enable -nj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nj"
          }
        },
        {
          "id": "bionj",
          "label": "Weighted joins",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-bionj"
          },
          "doc": "Purpose: Apply BIONJ-style weighting to joins and nearest-neighbor rearrangements.\nValue: A switch taking no value.\nIf omitted: Unweighted joins are used.\nConditions: Select it when weighted joins are intended.\nExample: Enable -bionj.",
          "taffish:cli": {
            "origin": "local",
            "short": "-bionj"
          }
        },
        {
          "id": "slow",
          "label": "Exhaustive joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-slow"
          },
          "doc": "Purpose: Compare candidate joins exhaustively.\nValue: A switch taking no value.\nIf omitted: The normal visible-set and top-hit heuristics are used.\nConditions: The binary rejects combining -slow and -fastest.\nExample: Enable -slow.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slow"
          }
        },
        {
          "id": "fastest",
          "label": "Fastest joining search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "-fastest"
          },
          "doc": "Purpose: Search the visible candidates and update out-distances lazily.\nValue: A switch taking no value.\nIf omitted: The normal joining search is used.\nConditions: Enables second-level top hits and changes the refresh fraction to 0.5. A later -no2nd or -refresh can override its corresponding setting.\nExample: Enable -fastest.",
          "taffish:cli": {
            "origin": "local",
            "short": "-fastest"
          }
        },
        {
          "id": "top",
          "label": "Enable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-top"
          },
          "doc": "Purpose: Re-enable lists of promising join partners.\nValue: A switch taking no value.\nIf omitted: Top-hit lists are enabled by default.\nConditions: An active multiplier governs list size. Use -topm to give an explicit multiplier.\nExample: Enable -top.",
          "taffish:cli": {
            "origin": "local",
            "short": "-top"
          }
        },
        {
          "id": "no_top",
          "label": "Disable top-hit lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-notop"
          },
          "doc": "Purpose: Set the top-hit multiplier to zero and compare partners without those lists.\nValue: A switch taking no value.\nIf omitted: The list multiplier starts at 1.0.\nConditions: A positive later -topm can re-enable the lists.\nExample: Enable -notop.",
          "taffish:cli": {
            "origin": "local",
            "short": "-notop"
          }
        },
        {
          "id": "top_multiplier",
          "label": "Top-hit list multiplier",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-topm"
          },
          "doc": "Purpose: Scale the target list size by the square root of the number of sequences.\nValue: One numeric value.\nIf omitted: The multiplier is 1.0.\nConditions: Use a positive value when setting -close or -refresh. Zero disables list use.\nExample: Pass -topm 1.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-topm"
          }
        },
        {
          "id": "close",
          "label": "Close-neighbor fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-close"
          },
          "doc": "Purpose: Set the distance fraction used to identify a close neighbor for top-hit estimation.\nValue: One numeric value.\nIf omitted: The release chooses its normal close-neighbor heuristic.\nConditions: The fraction must be strictly between zero and one and the list multiplier must be positive.\nExample: Pass -close 0.7.",
          "taffish:cli": {
            "origin": "local",
            "short": "-close"
          }
        },
        {
          "id": "refresh",
          "label": "Top-hit refresh fraction",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-refresh"
          },
          "doc": "Purpose: Refresh a join's list when its usable fraction falls below this value.\nValue: One numeric value.\nIf omitted: The initial fraction is 0.8. The -fastest switch sets it to 0.5.\nConditions: Supply a fraction strictly between zero and one with active top-hit lists.\nExample: Pass -refresh 0.6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-refresh"
          }
        },
        {
          "id": "second",
          "label": "Second-level top hits",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-2nd"
          },
          "doc": "Purpose: Enable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The ordinary search starts with this heuristic disabled.\nConditions: The fastest search already enables it.\nExample: Enable -2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-2nd"
          }
        },
        {
          "id": "no_second",
          "label": "Disable second-level lists",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-no2nd"
          },
          "doc": "Purpose: Disable the second level of the top-hit heuristic.\nValue: A switch taking no value.\nIf omitted: The normal search leaves it disabled. Fastest mode enables it.\nConditions: Place after -fastest to use the fastest search without second-level lists.\nExample: Enable -no2nd.",
          "taffish:cli": {
            "origin": "local",
            "short": "-no2nd"
          }
        },
        {
          "id": "slow_nni",
          "label": "Thorough rearrangement search",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-slownni"
          },
          "doc": "Purpose: Turn off the heuristic that skips apparently constant subtrees during NNI refinement.\nValue: A switch taking no value.\nIf omitted: FastTree uses the fast NNI heuristic.\nConditions: This affects minimum-evolution and likelihood refinement when their rounds are active.\nExample: Enable -slownni.",
          "taffish:cli": {
            "origin": "local",
            "short": "-slownni"
          }
        },
        {
          "id": "nni",
          "label": "Minimum-evolution NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-nni"
          },
          "doc": "Purpose: Set the number of minimum-evolution nearest-neighbor interchange rounds.\nValue: One integer.\nIf omitted: The release derives the normal round limit from sequence count.\nConditions: Setting zero also clears the current SPR round count. An explicit later -spr can set it again.\nExample: Pass -nni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nni"
          }
        },
        {
          "id": "spr",
          "label": "Subtree pruning rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-spr"
          },
          "doc": "Purpose: Set the number of minimum-evolution subtree-prune-regraft rounds.\nValue: One integer.\nIf omitted: The normal starting value is two rounds.\nConditions: The selected topology-refinement mode can turn these rounds off.\nExample: Pass -spr 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-spr"
          }
        },
        {
          "id": "spr_length",
          "label": "Maximum SPR move length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-sprlength"
          },
          "doc": "Purpose: Limit the distance a subtree can move in an SPR round.\nValue: One integer.\nIf omitted: The default maximum move length is 10.\nConditions: This applies when SPR rounds run.\nExample: Pass -sprlength 6.",
          "taffish:cli": {
            "origin": "local",
            "short": "-sprlength"
          }
        },
        {
          "id": "ml_nni",
          "label": "Likelihood NNI rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-mlnni"
          },
          "doc": "Purpose: Set the maximum number of approximately maximum-likelihood NNI rounds.\nValue: One integer.\nIf omitted: FastTree derives the regular limit from the number of sequences.\nConditions: Zero turns off these topology moves. The -mllen mode can still optimize branch lengths.\nExample: Pass -mlnni 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlnni"
          }
        },
        {
          "id": "ml_accuracy",
          "label": "Likelihood optimization rounds",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-mlacc"
          },
          "doc": "Purpose: Control how thoroughly the five branches are optimized around an NNI.\nValue: One integer.\nIf omitted: The usual level is 1, with extra work for close alternatives.\nConditions: Choose an integer of at least 1. Levels 2 and 3 apply additional optimization.\nExample: Pass -mlacc 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mlacc"
          }
        },
        {
          "id": "no_ml",
          "label": "Turn off likelihood refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-noml"
          },
          "doc": "Purpose: Disable maximum-likelihood NNI rounds for a minimum-evolution tree.\nValue: A switch taking no value.\nIf omitted: Likelihood refinement normally runs.\nConditions: With support enabled, this mode reports local minimum-evolution bootstrap support. The separate -nome switch affects minimum-evolution moves.\nExample: Enable -noml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noml"
          }
        },
        {
          "id": "ml_length",
          "label": "Optimize likelihood branch lengths",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-mllen"
          },
          "doc": "Purpose: Optimize branch lengths without likelihood NNI topology moves.\nValue: A switch taking no value.\nIf omitted: Normal likelihood refinement can also change topology.\nConditions: Combine with -nome and a chosen starting tree to retain its topology while optimizing lengths.\nExample: Enable -mllen.",
          "taffish:cli": {
            "origin": "local",
            "short": "-mllen"
          }
        },
        {
          "id": "no_me",
          "label": "Skip minimum-evolution refinement",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-nome"
          },
          "doc": "Purpose: Turn off the minimum-evolution NNI and SPR rounds.\nValue: A switch taking no value.\nIf omitted: Minimum-evolution NNI and SPR normally run.\nConditions: Select a starting topology to refine a specified tree.\nExample: Enable -nome.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nome"
          }
        },
        {
          "id": "exact",
          "label": "Legacy exact-posterior spelling",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-exactml"
          },
          "doc": "Purpose: Print the compatibility notice for exact posterior computation.\nValue: A switch taking no value.\nIf omitted: Exact posteriors are already the default.\nConditions: The alias -mlexact gives the same notice. This flag does not undo an earlier approximate-posterior switch.\nExample: Enable -exactml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-exactml"
          }
        },
        {
          "id": "approx",
          "label": "Approximate ancestral posteriors",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-approxml"
          },
          "doc": "Purpose: Use the approximate posterior calculation during likelihood work.\nValue: A switch taking no value.\nIf omitted: The exact calculation is used.\nConditions: The equivalent spelling -mlapprox is accepted. This setting concerns the likelihood phase.\nExample: Enable -approxml.",
          "taffish:cli": {
            "origin": "local",
            "short": "-approxml"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "rates",
          "label": "Six fixed GTR rates",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "-gtrrates"
          },
          "doc": "Purpose: Set the AC, AG, AT, CG, CT and GT substitution rates in that order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Rates are handled by the chosen native likelihood model.\nConditions: Pass six separate numbers, each at least 0.00001, for a nucleotide likelihood analysis.\nExample: Pass -gtrrates 1 2 1 1 2 1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrrates"
          }
        },
        {
          "id": "frequencies",
          "label": "Four fixed base frequencies",
          "type": [
            "null",
            {
              "type": "array",
              "items": "double"
            }
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-gtrfreq"
          },
          "doc": "Purpose: Set stationary frequencies in A, C, G, T order.\nValue: An ordered array of numbers, passed as separate arguments.\nIf omitted: Use the frequency handling of the selected native likelihood model.\nConditions: Supply four separate numbers, each at least 0.00001. The sum must be within 0.01 of one. The binary renormalizes accepted values.\nExample: Pass -gtrfreq 0.25 0.25 0.25 0.25.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtrfreq"
          }
        },
        {
          "id": "lg",
          "label": "LG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-lg"
          },
          "doc": "Purpose: Use the Le–Gascuel amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -lg.",
          "taffish:cli": {
            "origin": "local",
            "short": "-lg"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "transition",
          "label": "Custom protein transition matrix",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-trans",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read a tab-delimited amino acid transition matrix and stationary frequencies.\nValue: One readable file path.\nIf omitted: The native protein model supplies the transition matrix.\nConditions: Use amino acid order ARNDCQEGHILKMFPSTWYV and an additional * frequency column. The binary rejects use with -nt. The distribution includes wag.mat.\nExample: Pass -trans wag.mat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-trans"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "no_categories",
          "label": "Use one site rate",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-nocat"
          },
          "doc": "Purpose: Set the number of rate categories to one.\nValue: A switch taking no value.\nIf omitted: The default is twenty site-rate categories.\nConditions: A one-category run does not generate the multi-category Gamma site-score block.\nExample: Enable -nocat.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nocat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "constraint",
          "label": "Constraint alignment",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 43,
            "prefix": "-constraints",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Favor splits encoded by columns of a second alignment.\nValue: One readable file path.\nIf omitted: Search proceeds without these topology penalties.\nConditions: Use aligned 0, 1 and gap characters and identifiers matching the main alignment. Constraints may be violated. Inspect the final diagnostic.\nExample: Pass -constraints constraint.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraints"
          }
        },
        {
          "id": "constraint_weight",
          "label": "Constraint penalty",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-constraintWeight"
          },
          "doc": "Purpose: Set the tree-length penalty multiplied by violated constraints.\nValue: One numeric value.\nIf omitted: The default weight is 100.0.\nConditions: The numeric value must be greater than zero. It affects a run supplied with a constraint alignment.\nExample: Pass -constraintWeight 50.0.",
          "taffish:cli": {
            "origin": "local",
            "short": "-constraintWeight"
          }
        },
        {
          "id": "resamples",
          "label": "Local support resamples",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-boot"
          },
          "doc": "Purpose: Set the count of site resamples used for local support estimates.\nValue: One integer.\nIf omitted: The usual count is 1000.\nConditions: A positive count requests support. A count of zero disables it. These local values differ from support over separate input trees.\nExample: Pass -boot 32.",
          "taffish:cli": {
            "origin": "local",
            "short": "-boot"
          }
        },
        {
          "id": "seed",
          "label": "Random seed",
          "type": [
            "null",
            "long"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "-seed"
          },
          "doc": "Purpose: Initialize the native random number generator.\nValue: One integer seed.\nIf omitted: The built-in generator initializes its default sequence when needed.\nConditions: A fixed integer can repeat the sampling sequence under the same execution conditions.\nExample: Pass -seed 19.",
          "taffish:cli": {
            "origin": "local",
            "short": "-seed"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "verbose",
          "label": "Diagnostic verbosity",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 48,
            "prefix": "-verbose"
          },
          "doc": "Purpose: Set the integer native verbosity level.\nValue: One integer.\nIf omitted: Normal progress and model information are reported.\nConditions: A higher level emits more internals. Capture stderr when comparing runs.\nExample: Pass -verbose 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-verbose"
          }
        },
        {
          "id": "quiet",
          "label": "Suppress ordinary diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 49,
            "prefix": "-quiet"
          },
          "doc": "Purpose: Turn off the usual progress and model summaries.\nValue: A switch taking no value.\nIf omitted: The binary normally reports its settings and progress.\nConditions: Errors may still appear on stderr.\nExample: Enable -quiet.",
          "taffish:cli": {
            "origin": "local",
            "short": "-quiet"
          }
        },
        {
          "id": "no_progress",
          "label": "Suppress the progress indicator",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-nopr"
          },
          "doc": "Purpose: Turn off the progress indicator alone.\nValue: A switch taking no value.\nIf omitted: The progress indicator is normally available.\nConditions: Other diagnostics, including the model summary, can still appear.\nExample: Enable -nopr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nopr"
          }
        },
        {
          "id": "make_matrix",
          "label": "Write a distance matrix",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-makematrix"
          },
          "doc": "Purpose: Print a PHYLIP-style square distance table to stdout.\nValue: A switch taking no value.\nIf omitted: The calculation produces a Newick tree.\nConditions: The matrix bypasses tree inference. Supplying -out still opens or truncates that path and leaves it empty.\nExample: Enable -makematrix.",
          "taffish:cli": {
            "origin": "local",
            "short": "-makematrix"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: No separate run log is written.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: Trees go to standard output.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "trees",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named tree files",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.nwk",
              "*/*.nwk",
              "*.tree",
              "*/*.tree",
              "*.tre",
              "*/*.tre"
            ]
          }
        },
        {
          "id": "run_logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "label": "Named run logs",
          "doc": "Collection in this general form matches filename suffixes in the working directory or one non-hidden subdirectory. The native -out and -log arguments determine the contents. Use the named tree and log form to return both files by their exact relative paths.",
          "outputBinding": {
            "glob": [
              "*.log",
              "*/*.log"
            ]
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Feed aligned characters and identifiers over standard input. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Named output collection recognizes .nwk, .tree, .tre and .log at the job root and one non-hidden subdirectory. Retrieve other writable destinations separately. A zero-byte path opened by -out during -makematrix is not matrix data."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "callable",
          "targets": []
        },
        "aliases": [
          "fasttreeMP"
        ],
        "groups": [
          {
            "key": "options",
            "label": "Inputs and options",
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "quote"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "raw"
              },
              {
                "input": "logdist"
              },
              {
                "input": "matrix_prefix"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "nj"
              },
              {
                "input": "bionj"
              },
              {
                "input": "slow"
              },
              {
                "input": "fastest"
              },
              {
                "input": "top"
              },
              {
                "input": "no_top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "no_me"
              },
              {
                "input": "exact"
              },
              {
                "input": "approx"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "categories"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "constraint"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "verbose"
              },
              {
                "input": "quiet"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "The alignment count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "The category count must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          },
          {
            "key": "positive-ml-accuracy",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "ml_accuracy"
              },
              "value": 1
            },
            "doc": "The optimization accuracy must be at least one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "ml_accuracy"
              }
            }
          },
          {
            "key": "positive-constraint-weight",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "constraint_weight"
              },
              "value": 0
            },
            "doc": "The constraint penalty must be greater than zero.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "constraint_weight"
              }
            }
          },
          {
            "key": "pseudocount-value",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "pseudo_weight"
              },
              "value": 0
            },
            "doc": "A numeric pseudocount weight must be nonnegative.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "pseudo_weight"
              }
            }
          },
          {
            "key": "fraction-close",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "close"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "close"
              }
            }
          },
          {
            "key": "fraction-refresh",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "gt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 0
                },
                {
                  "op": "lt",
                  "ref": {
                    "input": "refresh"
                  },
                  "value": 1
                }
              ]
            },
            "doc": "Use a fraction strictly between zero and one.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "refresh"
              }
            }
          },
          {
            "key": "tuning-with-disabled-lists",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "top_multiplier"
              }
            },
            "doc": "After -notop, explicitly re-enable the multiplier before tuning the lists.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_top"
                  },
                  "value": true
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "tuning-multiplier",
            "severity": "error",
            "assert": {
              "op": "gt",
              "ref": {
                "input": "top_multiplier"
              },
              "value": 0
            },
            "doc": "The multiplier in effect when tuning lists must be positive.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "top_multiplier"
                  }
                },
                {
                  "op": "any",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "close"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "refresh"
                      }
                    }
                  ]
                }
              ]
            }
          },
          {
            "key": "search-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "fastest"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "fastest"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The release rejects slow and fastest together.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "slow"
              },
              "value": true
            }
          },
          {
            "key": "protein-transition",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "nt"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "nt"
                  },
                  "value": false
                }
              ]
            },
            "doc": "The custom transition matrix is accepted only for protein alignments.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "transition"
              }
            }
          },
          {
            "key": "distance-table-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "no_matrix"
                    }
                  }
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "no_matrix"
                  },
                  "value": false
                }
              ]
            },
            "doc": "A named distance table cannot be combined with -nomatrix.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "matrix_prefix"
              }
            }
          },
          {
            "key": "count-rates",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "rates"
              },
              "min": 6,
              "max": 6
            },
            "doc": "Supply exactly 6 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rates"
              }
            }
          },
          {
            "key": "count-frequencies",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "frequencies"
              },
              "min": 4,
              "max": 4
            },
            "doc": "Supply exactly 4 values for this fixed-order native option.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "frequencies"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "protein",
            "label": "Infer a protein tree",
            "doc": "Read one aligned amino acid dataset and inspect the Newick topology, branch lengths and available local support.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "raw"
              },
              {
                "input": "quiet"
              },
              {
                "input": "seed"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "lg"
              },
              {
                "input": "wag"
              },
              {
                "input": "transition"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "approx"
              },
              {
                "input": "no_support"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "nt"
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
                "doc": "Infer the default JTT tree from six aligned protein sequences.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  }
                ]
              },
              {
                "key": "lg",
                "doc": "Use LG for the protein likelihood calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "lg"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "wag",
                "doc": "Use WAG for the protein likelihood calculation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "transition",
                "doc": "Load the release's WAG table as a staged File.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "transition"
                    },
                    "value": {
                      "class": "File",
                      "location": "wag.mat"
                    }
                  }
                ]
              },
              {
                "key": "uncorrected-profile",
                "doc": "Compare using unweighted residue mismatches and approximate posteriors, without local support.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_matrix"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "approx"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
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
                              "input": "nt"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "nt"
                          },
                          "value": false
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "nucleotide",
            "label": "Infer a nucleotide tree",
            "doc": "Select the nucleotide alphabet for aligned DNA. The default likelihood model is Jukes–Cantor; GTR can estimate or accept fixed parameters.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "no_support"
              },
              {
                "input": "gtr"
              },
              {
                "input": "rates"
              },
              {
                "input": "frequencies"
              },
              {
                "input": "quote"
              },
              {
                "input": "quiet"
              },
              {
                "input": "verbose"
              },
              {
                "input": "no_progress"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Infer the default nucleotide tree and inspect the tip labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "estimate-gtr",
                "doc": "Use the generalized time-reversible nucleotide model.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "fixed-gtr",
                "doc": "Pass six AC/AG/AT/CG/CT/GT rates and four A/C/G/T frequencies as individual numbers.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "rates"
                    },
                    "value": [
                      1,
                      2,
                      1,
                      1,
                      2,
                      1
                    ]
                  },
                  {
                    "ref": {
                      "input": "frequencies"
                    },
                    "value": [
                      0.25,
                      0.25,
                      0.25,
                      0.25
                    ]
                  }
                ]
              },
              {
                "key": "quote",
                "doc": "Preserve the six sample identifiers containing spaces in the FASTA headings.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "quoted.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "quote"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "quiet",
                "doc": "Suppress ordinary progress and model diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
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
                "key": "verbose",
                "doc": "Increase diagnostic detail while suppressing the progress indicator.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_progress"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "nt"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "series",
            "label": "Infer one tree per PHYLIP alignment",
            "doc": "Give the alignment count and a file or stream containing that many PHYLIP alignments. Read one Newick tree per line in input order.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "start"
              },
              {
                "input": "shared_start"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "number"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read two interleaved nucleotide alignments in sequence.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  }
                ]
              },
              {
                "key": "separate-starts",
                "doc": "Read one starting tree per alignment from two.nwk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              },
              {
                "key": "shared-start",
                "doc": "Reuse the first starting topology for both alignments.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "shared_start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-series",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "gt",
                      "ref": {
                        "input": "number"
                      },
                      "value": 1
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "save-tree",
            "label": "Save a named tree and optional log",
            "doc": "Write Newick to the selected path. Use a separate log path to retain the pre-final trees, settings and scores.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "quiet"
              },
              {
                "input": "gtr"
              },
              {
                "input": "log_name"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "tree_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Save the default nucleotide tree as tree.nwk.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.nwk"
                  }
                ]
              },
              {
                "key": "with-log",
                "doc": "Write one GTR tree to inferred.nwk and the intermediate records to fit.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "inferred.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "fit.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save-tree",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "gamma-scores",
            "label": "Save tree and site likelihoods",
            "doc": "Request a Gamma likelihood fit with multiple rate categories and a log. The Gamma20 records feed the PAUP-format helper. Sum the unrounded site scores conceptually, allowing for printed rounding.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              },
              {
                "input": "seed"
              },
              {
                "input": "verbose"
              },
              {
                "input": "categories"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "no_ml"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the 96 site scores and the GTR tree's Gamma20 log likelihood to run.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "run.log"
                  }
                ]
              },
              {
                "key": "four-categories",
                "doc": "Write Gamma4 records to four.log. The PAUP converter only emits its header for this file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 4
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "four.log"
                  }
                ]
              },
              {
                "key": "named",
                "doc": "Write the rescaled tree to gamma.nwk and 20-category records to gamma.log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "gamma.nwk"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "gamma.log"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gamma-scores",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gamma"
                      },
                      "value": true
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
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
                              "input": "no_categories"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_categories"
                          },
                          "value": false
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
                              "input": "categories"
                            }
                          }
                        },
                        {
                          "op": "gt",
                          "ref": {
                            "input": "categories"
                          },
                          "value": 1
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "ml_length"
                          },
                          "value": true
                        },
                        {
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
                                      "input": "no_ml"
                                    }
                                  }
                                },
                                {
                                  "op": "eq",
                                  "ref": {
                                    "input": "no_ml"
                                  },
                                  "value": false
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
                                      "input": "ml_nni"
                                    }
                                  }
                                },
                                {
                                  "op": "ne",
                                  "ref": {
                                    "input": "ml_nni"
                                  },
                                  "value": 0
                                }
                              ]
                            }
                          ]
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "runlog",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "distances",
            "label": "Calculate a pairwise distance matrix",
            "doc": "Return the PHYLIP-style square matrix on stdout. Row order follows the alignment. Leave the tree output path unused to avoid opening an empty file.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "number"
              },
              {
                "input": "no_matrix"
              },
              {
                "input": "raw"
              },
              {
                "input": "matrix_prefix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "make_matrix"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the Jukes–Cantor-corrected nucleotide matrix.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "raw",
                "doc": "Return observed pairwise differences per aligned nucleotide site.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "custom",
                "doc": "Make metric/dna.distances, .inverses and .eigenvalues available at the shared prefix, then request the raw table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "raw"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "matrix_prefix"
                    },
                    "value": "metric/dna"
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Compute the protein distance matrix with the default residue dissimilarities.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "make_matrix"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-distances",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "distance"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "support",
            "label": "Calculate or suppress local support",
            "doc": "Inspect internal labels on the inferred tree. Positive resample counts use local resampling, while -nosupport removes support labels.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              },
              {
                "input": "no_support"
              },
              {
                "input": "no_ml"
              },
              {
                "input": "nni"
              },
              {
                "input": "spr"
              },
              {
                "input": "spr_length"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "resamples"
              },
              {
                "input": "seed"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Request 32 local support resamples using seed 19.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 32
                  },
                  {
                    "ref": {
                      "input": "seed"
                    },
                    "value": 19
                  }
                ]
              },
              {
                "key": "omit",
                "doc": "Keep the tree and branch lengths while omitting local support labels.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "minimum-evolution",
                "doc": "Use minimum-evolution bootstrap support with 20 local resamples.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_ml"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "resamples"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "spr"
                    },
                    "value": 1
                  },
                  {
                    "ref": {
                      "input": "spr_length"
                    },
                    "value": 6
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-support",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "resamples"
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "no_support"
                          },
                          "value": true
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "refine",
            "label": "Refine a chosen starting topology",
            "doc": "Supply a tree with tip names matching the alignment. Select the refinement phases and inspect branch lengths on the result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "make_matrix"
              },
              {
                "input": "shared_start"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "start"
              },
              {
                "input": "no_me"
              },
              {
                "input": "ml_length"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Optimize likelihood lengths on the supplied topology by disabling both sets of topology moves.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "no_me"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_length"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "local-moves",
                "doc": "Start at the reference topology and run two likelihood NNI rounds at accuracy two.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "start"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-refine",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "defined",
                          "ref": {
                            "input": "start"
                          }
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "shared_start"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "constraints",
            "label": "Favor a specified split",
            "doc": "Supply the aligned 0/1/gap constraint columns and inspect the violation count in diagnostics alongside the tree.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "constraint_weight"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "constraint"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Support the A/B split encoded by the named constraint alignment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  }
                ]
              },
              {
                "key": "weighted",
                "doc": "Set the constraint-violation penalty to 50.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "constraint"
                    },
                    "value": {
                      "class": "File",
                      "location": "constraint.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "constraint_weight"
                    },
                    "value": 50.0
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-constraints",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "constraint"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "joining",
            "label": "Adjust tree search and distance heuristics",
            "doc": "Select one joining or refinement strategy for the prepared alignment. Compare the Newick topology and the search summary.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect the selected finite aligned FASTA or interleaved PHYLIP file to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              },
              {
                "input": "nj"
              },
              {
                "input": "top"
              },
              {
                "input": "top_multiplier"
              },
              {
                "input": "close"
              },
              {
                "input": "refresh"
              },
              {
                "input": "second"
              },
              {
                "input": "slow"
              },
              {
                "input": "no_top"
              },
              {
                "input": "pseudo_weight"
              },
              {
                "input": "pseudo"
              },
              {
                "input": "exact"
              },
              {
                "input": "logdist"
              },
              {
                "input": "make_matrix"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "nt"
              },
              {
                "input": "bionj"
              },
              {
                "input": "fastest"
              },
              {
                "input": "no_second"
              },
              {
                "input": "slow_nni"
              },
              {
                "input": "ml_nni"
              },
              {
                "input": "ml_accuracy"
              },
              {
                "input": "no_categories"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Run the fastest search with weighted joins and explicitly disable second-level top hits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bionj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "fastest"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_second"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow_nni"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "ml_nni"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "ml_accuracy"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "no_categories"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "top-hits",
                "doc": "Use regular joins with list size 1.2 times the square root of the sequence count, close fraction 0.7 and refresh fraction 0.6.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "nj"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "top_multiplier"
                    },
                    "value": 1.2
                  },
                  {
                    "ref": {
                      "input": "close"
                    },
                    "value": 0.7
                  },
                  {
                    "ref": {
                      "input": "refresh"
                    },
                    "value": 0.6
                  },
                  {
                    "ref": {
                      "input": "second"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "exhaustive",
                "doc": "Use exhaustive joins, turn off top-hit lists and weight pseudocounts by 0.7.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "slow"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_top"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo_weight"
                    },
                    "value": 0.7
                  }
                ]
              },
              {
                "key": "unit-pseudocount",
                "doc": "Use the bare pseudocount switch with its native unit weight.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "pseudo"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "legacy",
                "doc": "Request the legacy spellings for exact posteriors and log distances and inspect their compatibility messages.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Read the selected alignment file to end of stream."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "exact"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "logdist"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-joining",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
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
                              "input": "make_matrix"
                            }
                          }
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "make_matrix"
                          },
                          "value": false
                        }
                      ]
                    },
                    {
                      "op": "any",
                      "args": [
                        {
                          "op": "eq",
                          "ref": {
                            "input": "fastest"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "slow"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "top"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "pseudo"
                          },
                          "value": true
                        },
                        {
                          "op": "eq",
                          "ref": {
                            "input": "exact"
                          },
                          "value": true
                        },
                        {
                          "op": "defined",
                          "ref": {
                            "input": "pseudo_weight"
                          }
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "newick",
              "named-tree"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "One Newick tree per input alignment by default. With -out the tree is written to that file. A -makematrix run prints its square distance matrix here even with -out.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the version and model, search and support settings, tree progress and native errors here. Quiet mode suppresses ordinary messages.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "newick",
            "label": "Newick on standard output",
            "doc": "Read one tree per alignment on stdout. Local support labels, when requested, are internal-node proportions. Branch lengths describe inferred distances.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "tree_name"
                    }
                  }
                }
              ]
            }
          },
          {
            "key": "named-tree",
            "label": "Named Newick file",
            "doc": "The selected -out file contains one Newick tree per alignment. Check the leaf identifiers and branch lengths in that file.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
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
                          "input": "make_matrix"
                        }
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "make_matrix"
                      },
                      "value": false
                    }
                  ]
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "tree_name"
                  }
                }
              ]
            }
          },
          {
            "key": "distance",
            "label": "Pairwise distance table",
            "doc": "Read the sequence count, then labeled rows of the square PHYLIP-style matrix from stdout. The -out path remains empty in this mode.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "make_matrix"
              },
              "value": true
            }
          },
          {
            "key": "runlog",
            "label": "Run and likelihood log",
            "doc": "Read the selected -log file. In a 20-category Gamma fit inspect Gamma20LogLk for the tree score and Gamma20 rows for zero-based site indices and log likelihoods.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/arm64-FastTreeMP-expert/stderr",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log_name"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "All native parser switches are accounted for, including documented alternative spellings. Numeric vector element bounds, rate-frequency sums, alignment and companion-file contents, and runtime path visibility require native checks. Stream and file forms are separate. Explicit aliases use the canonical binding shown. Arbitrary named destinations need separate collection."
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
      "id": "#mp-save-stdin",
      "class": "CommandLineTool",
      "label": "Save named OpenMP tree and log from stdin",
      "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
      "baseCommand": [
        "taf-fasttree",
        "FastTreeMP"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Aligned sequence input",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Read aligned FASTA or interleaved PHYLIP on standard input.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: All rows must have equal length and unique identifiers.\nExample: Select dna.fa."
        },
        {
          "id": "nt",
          "label": "Nucleotide alignment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-nt"
          },
          "doc": "Purpose: Interpret the aligned characters as nucleotides.\nValue: A switch taking no value.\nIf omitted: The default alphabet is protein.\nConditions: Choose this for DNA in either FASTA or PHYLIP.\nExample: Enable -nt.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nt"
          }
        },
        {
          "id": "number",
          "label": "Number of alignments",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-n"
          },
          "doc": "Purpose: Read this many consecutive alignments and return one result per alignment.\nValue: One integer.\nIf omitted: One alignment is read.\nConditions: Use a positive count. Multiple alignments require interleaved PHYLIP with complete blocks.\nExample: Pass -n 2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-n"
          }
        },
        {
          "id": "gtr",
          "label": "GTR nucleotide model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-gtr"
          },
          "doc": "Purpose: Use the generalized time-reversible model for nucleotide likelihood calculations.\nValue: A switch taking no value.\nIf omitted: Nucleotide likelihood calculations use Jukes–Cantor.\nConditions: Use -nt for a nucleotide alignment. Fixed GTR rates or frequencies also enable GTR.\nExample: Enable -gtr.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gtr"
          }
        },
        {
          "id": "wag",
          "label": "WAG protein model",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "-wag"
          },
          "doc": "Purpose: Use the Whelan–Goldman amino acid substitution model.\nValue: A switch taking no value.\nIf omitted: Protein likelihood calculations ordinarily use JTT.\nConditions: Select for protein likelihood analysis.\nExample: Enable -wag.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wag"
          }
        },
        {
          "id": "categories",
          "label": "Site-rate categories",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-cat"
          },
          "doc": "Purpose: Choose the number of CAT rate categories.\nValue: One integer.\nIf omitted: The default is 20.\nConditions: The number must be positive. A value of one selects a single rate.\nExample: Pass -cat 4.",
          "taffish:cli": {
            "origin": "local",
            "short": "-cat"
          }
        },
        {
          "id": "gamma",
          "label": "Report discrete-Gamma likelihood",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-gamma"
          },
          "doc": "Purpose: After CAT optimization, estimate the Gamma shape and branch-length rescaling.\nValue: A switch taking no value.\nIf omitted: The final result uses the selected ordinary model without this step.\nConditions: Use a likelihood phase with more than one rate category. Add -log to retain per-site scores. GammaLogToPaup.pl reads the 20-category record names.\nExample: Enable -gamma.",
          "taffish:cli": {
            "origin": "local",
            "short": "-gamma"
          }
        },
        {
          "id": "no_support",
          "label": "Omit local support labels",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 47,
            "prefix": "-nosupport"
          },
          "doc": "Purpose: Turn off local support estimation and omit its internal-node labels.\nValue: A switch taking no value.\nIf omitted: Local branch support is usually calculated.\nConditions: The alias -noboot is accepted. A tree can still contain branch lengths.\nExample: Enable -nosupport.",
          "taffish:cli": {
            "origin": "local",
            "short": "-nosupport"
          }
        },
        {
          "id": "log_name",
          "label": "Run log destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-log",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Save settings, intermediate trees and available likelihood records.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Supply a writable runtime path distinct from the output tree and inputs. An existing file is truncated.\nExample: Pass -log run.log.",
          "taffish:cli": {
            "origin": "local",
            "short": "-log"
          }
        },
        {
          "id": "tree_name",
          "label": "Newick destination",
          "type": "string",
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 53,
            "prefix": "-out",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write inferred trees to the selected file.\nValue: One runtime-visible path.\nIf omitted: This form requires a value to collect each named product. The general tree form also supports native omission.\nConditions: Choose a writable path distinct from the log and input. Opening it truncates an existing file. Distance-matrix data always go to stdout.\nExample: Pass -out tree.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-out"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "tree",
          "type": "File",
          "label": "Named Newick tree",
          "doc": "The -out file, containing one Newick tree per alignment.",
          "outputBinding": {
            "glob": "$(inputs.tree_name)"
          }
        },
        {
          "id": "log",
          "type": "File",
          "label": "Named run log",
          "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
          "outputBinding": {
            "glob": "$(inputs.log_name)"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read aligned FASTA or interleaved PHYLIP on standard input. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "The tree is written to the supplied -out path. Standard output is usually empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "This focused form exposes common model, support, count and likelihood settings. The mp-stdin form documents the other FastTree options."
        ],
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "nt"
              },
              {
                "input": "number"
              },
              {
                "input": "gtr"
              },
              {
                "input": "wag"
              },
              {
                "input": "categories"
              },
              {
                "input": "gamma"
              },
              {
                "input": "no_support"
              },
              {
                "input": "log_name"
              },
              {
                "input": "tree_name"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "positive-number",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "number"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "number"
              }
            }
          },
          {
            "key": "positive-categories",
            "severity": "error",
            "assert": {
              "op": "ge",
              "ref": {
                "input": "categories"
              },
              "value": 1
            },
            "doc": "Supply a positive integer.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "categories"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "named",
            "label": "Return the chosen tree and log files",
            "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Read the selected finite aligned file on standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              },
              {
                "input": "nt"
              },
              {
                "input": "gtr"
              },
              {
                "input": "gamma"
              },
              {
                "input": "number"
              },
              {
                "input": "categories"
              },
              {
                "input": "wag"
              },
              {
                "input": "no_support"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "tree_name"
              },
              {
                "input": "log_name"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Use this form to return the Newick and run log as separate CWL Files regardless of extension. Choose two distinct literal relative filenames in the writable job directory, without glob characters. The output ports use the selected filenames directly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "result.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "model.trace"
                  }
                ]
              },
              {
                "key": "gamma",
                "doc": "Save the 20-category GTR result and per-site likelihoods using two extension-independent names.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "dna.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtr"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gamma"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "categories"
                    },
                    "value": 20
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "tree.data"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "rates.data"
                  }
                ]
              },
              {
                "key": "protein",
                "doc": "Fit the WAG protein model without support labels and collect the file paths exactly.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "protein.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "wag"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_support"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "protein.out"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "protein.run"
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two PHYLIP alignments and collect their trees and run records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected aligned FASTA or PHYLIP source."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "pair.phy"
                    }
                  },
                  {
                    "ref": {
                      "input": "nt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "number"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "tree_name"
                    },
                    "value": "pair.results"
                  },
                  {
                    "ref": {
                      "input": "log_name"
                    },
                    "value": "pair.notes"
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
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "tree_name"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "log_name"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "tree_name"
                        },
                        {
                          "input": "log_name"
                        }
                      ]
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "tree",
              "log"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tree is written to the supplied -out path. Standard output is usually empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Inspect model and search diagnostics, including the active thread count in the OpenMP build.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "tree",
            "label": "Named Newick tree",
            "doc": "The -out file, containing one Newick tree per alignment.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "log",
            "label": "Named run log",
            "doc": "The -log file, containing settings, intermediate trees and any available Gamma scores.",
            "kind": "file",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/share/doc/fasttree/FastTree.c",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "complete",
          "basis": "The scenario collects two named products using the supplied literal relative output paths. Preserve separate paths for stdout, stderr, inputs, tree and log. The full native option set is available in the corresponding general tree form."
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
      "id": "#compare-files",
      "class": "CommandLineTool",
      "label": "Compare Newick splits and branch lengths with two positional files",
      "doc": "Compare each tree in the first file with the corresponding tree in the second. Use unrooted trees; the two children of a binary root can duplicate a split in this release. Give exactly two positional files in this order. Select the named form to add switches.",
      "baseCommand": [
        "taf-fasttree",
        "CompareTree.pl"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the topology whose splits will be inspected.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply Newick with identifiers that can be matched to the comparison input.\nExample: Select reference.nwk."
        },
        {
          "id": "comparison",
          "label": "Comparison trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match splits and report branch data from this second tree file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: There must be a partner tree for every tree in the first file.\nExample: Select alternate.nwk."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available.",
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
          "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "reference"
              },
              {
                "input": "comparison"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "splits",
            "label": "Compare internal splits",
            "doc": "Inspect the E/F match and the two missing second-tree splits. Read Frac in stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the E/F match and the two missing second-tree splits. Read Frac in stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "alternate.nwk"
                    }
                  }
                ]
              },
              {
                "key": "identical",
                "doc": "Compare a tree with itself; the three internal splits all match.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two tree pairs and inspect the two summaries on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-splits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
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
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "id": "#compare-named",
      "class": "CommandLineTool",
      "label": "Compare Newick splits and branch lengths with named options",
      "doc": "Compare each tree in the first file with the corresponding tree in the second. Use unrooted trees; the two children of a binary root can duplicate a split in this release.",
      "baseCommand": [
        "taf-fasttree",
        "CompareTree.pl"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the topology whose splits will be inspected.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply Newick with identifiers that can be matched to the comparison input.\nExample: Select reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-tree"
          }
        },
        {
          "id": "comparison",
          "label": "Comparison trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-versus",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Match splits and report branch data from this second tree file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: There must be a partner tree for every tree in the first file.\nExample: Select alternate.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-versus"
          }
        },
        {
          "id": "debug",
          "label": "Native debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-debug"
          },
          "doc": "Purpose: Pass the release's accepted debug switch to the comparison script.\nValue: One switch taking no value.\nIf omitted: The standard summary is used.\nConditions: In this release CompareTree.pl parses debug without a separate debug output branch.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        },
        {
          "id": "leaves",
          "label": "Include leaf branches",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-leaf"
          },
          "doc": "Purpose: Append one row per matched leaf to compare its branch length.\nValue: One switch taking no value.\nIf omitted: Only informative internal splits are tabulated.\nConditions: Both trees need matching leaves after any simplification.\nExample: Enable -leaf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-leaf"
          }
        },
        {
          "id": "simplify",
          "label": "Restrict to common leaves",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-simplify"
          },
          "doc": "Purpose: Remove leaves absent from either tree before comparing splits.\nValue: One switch taking no value.\nIf omitted: The full trees are compared.\nConditions: Use when the input trees have different tip sets.\nExample: Enable -simplify.",
          "taffish:cli": {
            "origin": "local",
            "short": "-simplify"
          }
        },
        {
          "id": "wanderers",
          "label": "Report top wandering leaves",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-wanders"
          },
          "doc": "Purpose: Rank leaf contributions around internal splits absent from the second tree.\nValue: One switch taking no value.\nIf omitted: This ranking is omitted.\nConditions: Read the additional Top Wanderers line from stderr. Ties can appear in differing orders.\nExample: Enable -wanders.",
          "taffish:cli": {
            "origin": "local",
            "short": "-wanders"
          }
        },
        {
          "id": "no_boot",
          "label": "Skip maximum support difference",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "-noboot"
          },
          "doc": "Purpose: Suppress calculation of the maximum difference between matched bootstrap labels.\nValue: One switch taking no value.\nIf omitted: The summary can include MaxBtDf when both supports are present.\nConditions: The Boot1 and Boot2 columns remain in the data table.\nExample: Enable -noboot.",
          "taffish:cli": {
            "origin": "local",
            "short": "-noboot"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available.",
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
          "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "reference"
              },
              {
                "input": "comparison"
              },
              {
                "input": "debug"
              },
              {
                "input": "leaves"
              },
              {
                "input": "simplify"
              },
              {
                "input": "wanderers"
              },
              {
                "input": "no_boot"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "splits",
            "label": "Compare internal splits",
            "doc": "Inspect the E/F match and the two missing second-tree splits. Read Frac in stderr.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the E/F match and the two missing second-tree splits. Read Frac in stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "alternate.nwk"
                    }
                  }
                ]
              },
              {
                "key": "identical",
                "doc": "Compare a tree with itself; the three internal splits all match.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Read two tree pairs and inspect the two summaries on stderr.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-splits",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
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
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "leaves",
            "label": "Compare terminal branch lengths",
            "doc": "Read the six leaf rows along with the three internal rows.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              },
              {
                "input": "leaves"
              },
              {
                "input": "wanderers"
              },
              {
                "input": "no_boot"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              },
              {
                "input": "leaves"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the six leaf rows along with the three internal rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "alternate.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "leaves"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "details",
                "doc": "Request the wanderer list and suppress the maximum support difference while retaining leaf rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "alternate.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "leaves"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "wanderers"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "no_boot"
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
                "key": "select-leaves",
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
                            "input": "reference"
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
                    {
                      "op": "eq",
                      "ref": {
                        "input": "leaves"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "intersection",
            "label": "Compare trees on shared tip names",
            "doc": "Reduce both trees to their shared tips and compare matching splits.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              },
              {
                "input": "simplify"
              },
              {
                "input": "leaves"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "comparison"
              },
              {
                "input": "simplify"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Reduce both trees to their shared tips and compare matching splits.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "fewer.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "simplify"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "leaf-lengths",
                "doc": "Include the five shared leaves after simplifying the input trees.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "comparison"
                    },
                    "value": {
                      "class": "File",
                      "location": "fewer.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "simplify"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "leaves"
                    },
                    "value": true
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-intersection",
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
                            "input": "reference"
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
                    {
                      "op": "eq",
                      "ref": {
                        "input": "simplify"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the tab-separated Len1, Boot1, Len2, Boot2, NDesc, LeafA, LeafB, Node1 and Node2 columns. Rows follow splits in the first tree. Unmatched splits have empty second-tree cells.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the Splits summary for each tree pair. Found and Total count directional internal splits. Frac is their ratio; MaxLnDf and MaxBtDf summarize matched lengths and support when available.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareTree.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "id": "#bootstrap-files",
      "class": "CommandLineTool",
      "label": "Annotate a reference tree from replicates with two positional files",
      "doc": "Use the first reference tree and all trees in a separate bootstrap file. Internal labels become observed split frequencies. Give exactly two positional files in this order. Select the named form to add switches.",
      "baseCommand": [
        "taf-fasttree",
        "CompareToBootstrap.pl"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the topology whose splits will be inspected.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply Newick with identifiers that can be matched to the comparison input.\nExample: Select reference.nwk."
        },
        {
          "id": "replicates",
          "label": "Bootstrap replicate trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Count the reference split across the trees read from this file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply at least one replicate tree.\nExample: Select replicates.nwk."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress.",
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
          "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "reference"
              },
              {
                "input": "replicates"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "annotate",
            "label": "Compute replicate proportions",
            "doc": "Compare three trees. The A/B and C/D splits occur twice; E/F occurs in all three.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "replicates"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "replicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare three trees. The A/B and C/D splits occur twice; E/F occurs in all three.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "replicates"
                    },
                    "value": {
                      "class": "File",
                      "location": "replicates.nwk"
                    }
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
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "replicates"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "id": "#bootstrap-named",
      "class": "CommandLineTool",
      "label": "Annotate a reference tree from replicates with named options",
      "doc": "Use the first reference tree and all trees in a separate bootstrap file. Internal labels become observed split frequencies.",
      "baseCommand": [
        "taf-fasttree",
        "CompareToBootstrap.pl"
      ],
      "inputs": [
        {
          "id": "reference",
          "label": "Reference trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "-tree",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Read the topology whose splits will be inspected.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply Newick with identifiers that can be matched to the comparison input.\nExample: Select reference.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-tree"
          }
        },
        {
          "id": "replicates",
          "label": "Bootstrap replicate trees",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-boot",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Count the reference split across the trees read from this file.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Supply at least one replicate tree.\nExample: Select replicates.nwk.",
          "taffish:cli": {
            "origin": "local",
            "short": "-boot"
          }
        },
        {
          "id": "debug",
          "label": "Native debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-debug"
          },
          "doc": "Purpose: Show the bootstrap read and match events.\nValue: One switch taking no value.\nIf omitted: The standard summary is used.\nConditions: The normal replicate total is still reported.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress.",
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
          "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "reference"
              },
              {
                "input": "replicates"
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
            "key": "annotate",
            "label": "Compute replicate proportions",
            "doc": "Compare three trees. The A/B and C/D splits occur twice; E/F occurs in all three.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "replicates"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "replicates"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Compare three trees. The A/B and C/D splits occur twice; E/F occurs in all three.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "replicates"
                    },
                    "value": {
                      "class": "File",
                      "location": "replicates.nwk"
                    }
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Report intermediate progress and verify the count of three replicates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "replicates"
                    },
                    "value": {
                      "class": "File",
                      "location": "replicates.nwk"
                    }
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
                "key": "select-annotate",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "reference"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "replicates"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the reference tree in Newick with three-decimal internal support proportions and its original lengths.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read the number of replicate trees consumed. Debug mode adds intermediate progress.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/CompareToBootstrap.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "id": "#paup",
      "class": "CommandLineTool",
      "label": "Convert Gamma20 logs to a PAUP-style site table",
      "doc": "Supply one or more FastTree logs in their intended tree order. Generate each with -gamma -log and the 20-category likelihood model. The helper reads Gamma20LogLk and Gamma20 site records.",
      "baseCommand": [
        "taf-fasttree",
        "GammaLogToPaup.pl"
      ],
      "inputs": [
        {
          "id": "logs",
          "label": "Gamma likelihood logs",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the numerical input records in the order supplied.\nValue: An ordered list of local log files.\nIf omitted: At least one file is required.\nConditions: The input must contain Gamma20 records for site scores. Other category counts do not populate the table.\nExample: Use gamma.log followed by jc.log."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The tab-separated header is Tree, -lnL, Site, -lnL. Each Gamma20LogLk record begins the next numbered tree, followed by one-based site indices and negated scores. A single log can contain multiple trees. A readable log without matching records can yield only the header.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "A missing or unreadable file causes failure, possibly after the header or earlier files have already been printed.",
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
          "doc": "The tab-separated header is Tree, -lnL, Site, -lnL. Each Gamma20LogLk record begins the next numbered tree, followed by one-based site indices and negated scores. A single log can contain multiple trees. A readable log without matching records can yield only the header."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "A missing or unreadable file causes failure, possibly after the header or earlier files have already been printed."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "logs"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "at-least-one-log",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "logs"
              },
              "min": 1
            },
            "doc": "The program requires one or more log filenames.",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "sites",
            "label": "Extract site likelihoods",
            "doc": "Convert one tree total and its 96 site scores to PAUP-style negative log likelihoods.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "logs"
              }
            ],
            "common": [
              {
                "input": "logs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Convert one tree total and its 96 site scores to PAUP-style negative log likelihoods.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "gamma.log"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "wrong-category",
                "doc": "Check the header-only output possible with a readable four-category log.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "four.log"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "series-log",
                "doc": "Convert a single two-alignment log into two numbered tree totals and 192 site rows.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "multi.log"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-sites",
                "severity": "error",
                "assert": {
                  "op": "count",
                  "ref": {
                    "input": "logs"
                  },
                  "min": 1
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
            ]
          },
          {
            "key": "ordered",
            "label": "Combine logs in a defined order",
            "doc": "Combine the distinct GTR and Jukes–Cantor likelihood logs. Tree numbering follows the list.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "logs"
              }
            ],
            "common": [
              {
                "input": "logs"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Combine the distinct GTR and Jukes–Cantor likelihood logs. Tree numbering follows the list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "gamma.log"
                      },
                      {
                        "class": "File",
                        "location": "jc.log"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "reverse",
                "doc": "Reverse the input order; tree 1 now has the Jukes–Cantor total.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "logs"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "jc.log"
                      },
                      {
                        "class": "File",
                        "location": "gamma.log"
                      }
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
                  "op": "count",
                  "ref": {
                    "input": "logs"
                  },
                  "min": 2
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The tab-separated header is Tree, -lnL, Site, -lnL. Each Gamma20LogLk record begins the next numbered tree, followed by one-based site indices and negated scores. A single log can contain multiple trees. A readable log without matching records can yield only the header.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "A missing or unreadable file causes failure, possibly after the header or earlier files have already been printed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/GammaLogToPaup.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/series-log-01/result.json"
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
      "id": "#reroot-midpoint",
      "class": "CommandLineTool",
      "label": "Root at the midpoint",
      "doc": "Place the root halfway along the longest tip-to-tip path. Supply branch lengths to measure the path.",
      "baseCommand": [
        "taf-fasttree",
        "reroot.pl",
        "-midpoint"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Newick trees supplying stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Read the selected Newick tree stream.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Choose a finite file with matching tip names and numerical branch lengths for midpoint distances.\nExample: Select reference.nwk."
        },
        {
          "id": "debug",
          "label": "Native debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-debug"
          },
          "doc": "Purpose: Request the reroot script's debug setting.\nValue: One switch taking no value.\nIf omitted: The normal output is just the rooted trees.\nConditions: Split mode reports its chosen root node. Midpoint mode does not print that split-mode message.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the selected Newick tree stream. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "debug"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "root",
            "label": "Root at the midpoint",
            "doc": "Place the root halfway along the longest tip-to-tip path. Supply branch lengths to measure the path.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Feed one or more finite Newick trees to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "debug"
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
                "doc": "Place the root halfway along the longest tip-to-tip path. Supply branch lengths to measure the path.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected Newick input as stdin."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Request debug output while checking the same rooted tree.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected Newick input as stdin."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  }
                ]
              },
              {
                "key": "series",
                "doc": "Re-root both input trees supplied through stdin.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected Newick input as stdin."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "two.nwk"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-root",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stream_source"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "stdin": "$(inputs.stream_source.path)"
    },
    {
      "id": "#reroot-split",
      "class": "CommandLineTool",
      "label": "Root between specified leaf sets",
      "doc": "Give two identifier files in order and supply the Newick trees on stdin. Use disjoint, represented groups whose least common ancestors can be distinguished.",
      "baseCommand": [
        "taf-fasttree",
        "reroot.pl"
      ],
      "inputs": [
        {
          "id": "stream_source",
          "label": "Newick trees supplying stdin",
          "type": "File",
          "taffish:inputRole": "input-path",
          "doc": "Purpose: Read the selected Newick tree stream.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Choose a finite file with matching tip names and numerical branch lengths for midpoint distances.\nExample: Select reference.nwk."
        },
        {
          "id": "debug",
          "label": "Native debug switch",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-debug"
          },
          "doc": "Purpose: Request the reroot script's debug setting.\nValue: One switch taking no value.\nIf omitted: The normal output is just the rooted trees.\nConditions: Split mode reports its chosen root node. Midpoint mode does not print that split-mode message.\nExample: Enable -debug.",
          "taffish:cli": {
            "origin": "local",
            "short": "-debug"
          }
        },
        {
          "id": "left",
          "label": "Left split identifiers",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Identify one side of the desired root.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use one tip identifier per line. Use disjoint sets and names represented in the tree.\nExample: Select left.txt."
        },
        {
          "id": "right",
          "label": "Right split identifiers",
          "type": "File",
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 11,
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Identify one side of the desired root.\nValue: One readable file.\nIf omitted: Supply this file for this form.\nConditions: Use one tip identifier per line. Use disjoint sets and names represented in the tree.\nExample: Select right.txt."
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "type": "File",
          "label": "Captured standard error",
          "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Read the selected Newick tree stream. The CWL process redirects the selected file to stdin."
        },
        "stdout": {
          "role": "mixed",
          "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug."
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
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "date": "2026-12-02",
          "scope": [
            "Checked outputs and expected native failures on isolated linux/arm64 and linux/amd64 images."
          ],
          "evidence": "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
                "input": "debug"
              },
              {
                "input": "left"
              },
              {
                "input": "right"
              }
            ]
          }
        ],
        "rules": [],
        "scenarios": [
          {
            "key": "root",
            "label": "Root between specified leaf sets",
            "doc": "Give two identifier files in order and supply the Newick trees on stdin. Use disjoint, represented groups whose least common ancestors can be distinguished.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Feed one or more finite Newick trees to standard input."
            },
            "inputs": [
              {
                "input": "stream_source"
              },
              {
                "input": "left"
              },
              {
                "input": "right"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "stream_source"
              },
              {
                "input": "left"
              },
              {
                "input": "right"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Give two identifier files in order and supply the Newick trees on stdin. Use disjoint, represented groups whose least common ancestors can be distinguished.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected Newick input as stdin."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "left"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "right"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.txt"
                    }
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Check the chosen root diagnostic and the disjoint group separation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "Use the selected Newick input as stdin."
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream_source"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.nwk"
                    }
                  },
                  {
                    "ref": {
                      "input": "left"
                    },
                    "value": {
                      "class": "File",
                      "location": "left.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "right"
                    },
                    "value": {
                      "class": "File",
                      "location": "right.txt"
                    }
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
                "key": "select-root",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "stream_source"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "left"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "right"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
                  "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read one rerooted Newick tree per input tree on stdout. On the reference fixture, all fifteen pairwise tip distances are preserved.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Empty input and invalid leaf splits cause diagnostics. Split mode can print its chosen root node under -debug.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/intake-02/result.json",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/SOURCE-NOTES.md",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/reroot.pl",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/source/image/bin/MOTree.pm",
              "../../../../../../logs/bio/tools/fasttree/2.2.0-r1/rev-1/native-audit-02/result.json"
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
      "stdin": "$(inputs.stream_source.path)",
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
