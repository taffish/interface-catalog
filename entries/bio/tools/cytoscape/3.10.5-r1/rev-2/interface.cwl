{
  "cwlVersion": "v1.2",
  "$namespaces": {
    "taffish": "https://taffish.com/ns/cwl#"
  },
  "taffish:profile": "help-v1-draft5",
  "taffish:revision": 2,
  "taffish:status": "ready",
  "taffish:baseLanguage": "en",
  "taffish:entryCoverage": "complete",
  "taffish:entryBasis": "The published launcher offers cytoscape-gui (default) and cytoscape-identity, plus its own package queries. The packaging smoke tool is reserved for maintainers. Java, noVNC, Karaf and unrelated network-generating applications have no separate user form in this package.",
  "taffish:app": {
    "repository": "https://github.com/taffish/cytoscape",
    "name": "cytoscape",
    "version": "3.10.5-r1",
    "command": "taf-cytoscape"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a Cytoscape task",
      "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions.",
      "baseCommand": [
        "taf-cytoscape",
        "--help"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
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
          "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Executed the published wrapper's host query in a private home and verified the output."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/result.json",
          "date": "2026-11-30"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#desktop",
            "#supervisor-help",
            "#identity",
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
            "key": "show",
            "label": "Choose a Cytoscape task",
            "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions.",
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
                "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions.",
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
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print package help, including backend examples. With no arguments the wrapper starts an interactive desktop. Select Desktop for graph viewing or session files, Supervisor options for its switches, or Runtime identity for the installed Java and application versions.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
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
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Read the TAFFISH package version",
      "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed.",
      "baseCommand": [
        "taf-cytoscape",
        "--version"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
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
          "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/version/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Executed the published wrapper's host query in a private home and verified the output."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/result.json",
          "date": "2026-11-30"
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
            "key": "show",
            "label": "Read the TAFFISH package version",
            "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed.",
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
                "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed.",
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
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the wrapper name, complete package version 3.10.5-r1, package kind and repository. The short spelling is -v. No desktop or input data are needed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/version/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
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
    },
    {
      "id": "#compile-preview",
      "class": "CommandLineTool",
      "label": "Preview the launcher command",
      "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command.",
      "baseCommand": [
        "taf-cytoscape",
        "--compile"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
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
          "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr."
        }
      },
      "taffish:coverage": {
        "inputs": "partial",
        "outputs": "complete",
        "missingInputs": [
          "The form previews the default desktop. At a terminal add the exact native arguments after --compile to see their runner."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/compile/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Executed the published wrapper's host query in a private home and verified the output."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/result.json",
          "date": "2026-11-30"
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
            "key": "show",
            "label": "Preview the launcher command",
            "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command.",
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
                "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command.",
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
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the generated backend runner for the default desktop without starting it. The terminal also accepts arguments after --compile to preview an explicit command.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/host-01/compile/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "partial",
          "results": "complete",
          "basis": "Coverage applies to the named forms and typed fields. Check the documented native prerequisites and filesystem conditions separately."
        }
      },
      "stderr": "capture.stderr"
    },
    {
      "id": "#supervisor-help",
      "class": "CommandLineTool",
      "label": "Read the supervisor options",
      "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed.",
      "baseCommand": [
        "taf-cytoscape",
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
          "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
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
          "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Actual query against the installed program in the digest-pinned linux/arm64 image with networking disabled."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/result.json",
          "date": "2026-11-30"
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
            "key": "show",
            "label": "Read the supervisor options",
            "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed.",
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
                "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed.",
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
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Print the native cytoscape-gui help, including its session paths, geometry and ports. The explicit cytoscape-gui -h route is equivalent. No display or files are needed.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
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
    },
    {
      "id": "#identity",
      "class": "CommandLineTool",
      "label": "Check the installed desktop runtime",
      "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64.",
      "baseCommand": [
        "taf-cytoscape",
        "cytoscape-identity"
      ],
      "inputs": [],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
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
          "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for a query or launcher error. The successful query has empty stderr."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/identity/stdout"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Actual query against the installed program in the digest-pinned linux/arm64 image with networking disabled."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/result.json",
          "date": "2026-11-30"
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
            "key": "show",
            "label": "Check the installed desktop runtime",
            "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64.",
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
                "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64.",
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
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/identity/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Check the installed launcher bundle, Java 17, OpenJFX libraries and noVNC assets without starting a desktop. Read the application version and native architecture from stdout. The fixed arm64 artifact reports Cytoscape 3.10.5, Java 17, OpenJFX 22.0.2 and arm64.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/identity/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for a query or launcher error. The successful query has empty stderr.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/identity/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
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
    },
    {
      "id": "#desktop",
      "class": "CommandLineTool",
      "label": "Start the Cytoscape network desktop",
      "doc": "Use Cytoscape Desktop to inspect, arrange and style local graphs. Start empty, import GML at startup, or open a saved CYS inside the GUI. This is an interactive foreground process. The terminal prints the address before readiness. Docker and Podman require a separate loopback host port mapping. On a shared host network set --bind-address 127.0.0.1 explicitly. Wire up access before starting an interactive run. A batch CWL runner captures streams when the process ends.",
      "baseCommand": [
        "taf-cytoscape",
        "cytoscape-gui"
      ],
      "inputs": [
        {
          "id": "network",
          "label": "Network to open",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 1,
            "prefix": "--network",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Import a local GML graph into the desktop at startup.\nValue: One readable nonempty local GML file. The suffix is checked without regard to case. Nodes, edges and node attributes come from the file.\nIf omitted: Open an empty desktop. Existing CYS sessions can be opened from the File menu after startup.\nConditions: The parser checks the file and suffix. Cytoscape reads the contents later. Use a host-mounted path. This option accepts GML only.\nExample: Choose metro.gml to open the four-station example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--network"
          },
          "taffish:nativeDefault": {
            "doc": "Open an empty desktop. Existing CYS sessions can be opened from the File menu after startup."
          }
        },
        {
          "id": "outdir",
          "label": "Working and export directory",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 2,
            "prefix": "--outdir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the working directory used by the desktop and its components.\nValue: A writable path. Missing parent directories are created. In a CWL job choose a relative location to collect files saved there.\nIf omitted: Use the current working directory.\nConditions: You choose a name and confirm Save or Export in Cytoscape. The directory selection alone creates no CYS or image. Keep it on persistent storage when running interactively.\nExample: Use exports and save metro.cys or metro.png there.",
          "taffish:cli": {
            "origin": "local",
            "long": "--outdir"
          },
          "taffish:nativeDefault": {
            "doc": "Use the current working directory."
          }
        },
        {
          "id": "log_dir",
          "label": "Retained session diagnostics",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "directory-path",
          "inputBinding": {
            "position": 3,
            "prefix": "--log-dir",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep component logs and session diagnostics after the desktop closes.\nValue: A writable parent path. The supervisor creates a private cytoscape-gui-* directory below it and prints its location.\nIf omitted: Keep the private session under the temporary directory and remove it after successful cleanup.\nConditions: After normal cleanup disposable profile data are removed. A retained session can contain geometry.json, processes.json, component logs and karaf-data/log. These files describe the desktop, not the graph.\nExample: Set session logs as the parent to keep this run's diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "long": "--log-dir"
          },
          "taffish:nativeDefault": {
            "doc": "Keep the private session under the temporary directory and remove it after successful cleanup."
          }
        },
        {
          "id": "port",
          "label": "Desktop HTTP listening port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--port"
          },
          "doc": "Purpose: Select the HTTP/noVNC listener inside the running environment.\nValue: Integer from 1024 through 65535.\nIf omitted: Listen on port 5800.\nConditions: Choose different HTTP, VNC and CyREST ports. For Docker or Podman publish only the HTTP port on host loopback. Apptainer on a shared network uses the actual listening port.\nExample: 15800 makes the supervisor listen on HTTP port 15800.",
          "taffish:cli": {
            "origin": "local",
            "long": "--port"
          },
          "taffish:nativeDefault": {
            "doc": "Listen on port 5800."
          }
        },
        {
          "id": "host_port",
          "label": "Port in the displayed browser URL",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--host-port"
          },
          "doc": "Purpose: Set the port printed in the browser URL and SSH tunnel hint.\nValue: Integer from 1024 through 65535.\nIf omitted: Print the value of the HTTP listening port.\nConditions: The value changes the printed link only. Configure host-to-container mapping separately when the host port differs.\nExample: 15800 with the default internal port corresponds to a Docker/Podman loopback mapping of 127.0.0.1:15800:5800.",
          "taffish:cli": {
            "origin": "local",
            "long": "--host-port"
          },
          "taffish:nativeDefault": {
            "doc": "Print the value of the HTTP listening port."
          }
        },
        {
          "id": "vnc_port",
          "label": "Private VNC port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--vnc-port"
          },
          "doc": "Purpose: Select the supervisor's local VNC endpoint for the noVNC bridge.\nValue: Integer from 1024 through 65535.\nIf omitted: Use private port 5901.\nConditions: It must differ from both the HTTP and CyREST listeners. Keep this private port inside the session.\nExample: 15901 selects a separate VNC port for the additional desktop.",
          "taffish:cli": {
            "origin": "local",
            "long": "--vnc-port"
          },
          "taffish:nativeDefault": {
            "doc": "Use private port 5901."
          }
        },
        {
          "id": "rest_port",
          "label": "Private Cytoscape REST port",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--rest-port"
          },
          "doc": "Purpose: Select the loopback CyREST endpoint used to check the application version and GML import.\nValue: Integer from 1024 through 65535.\nIf omitted: Use private port 5902.\nConditions: Choose a port different from the HTTP and VNC listeners. The browser uses the HTTP endpoint. Keep CyREST private.\nExample: 15902 selects a separate CyREST port for the additional desktop.",
          "taffish:cli": {
            "origin": "local",
            "long": "--rest-port"
          },
          "taffish:nativeDefault": {
            "doc": "Use private port 5902."
          }
        },
        {
          "id": "display",
          "label": "Virtual X display",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--display",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose which X display the private desktop owns.\nValue: A colon followed by one to four decimal digits.\nIf omitted: Use display :1.\nConditions: Select an unused display. The supervisor reports occupied endpoints and leaves them in place.\nExample: :27 selects display 27 for the additional desktop.",
          "taffish:cli": {
            "origin": "local",
            "long": "--display"
          },
          "taffish:nativeDefault": {
            "doc": "Use display :1."
          }
        },
        {
          "id": "geometry",
          "label": "Virtual desktop size",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--geometry",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the width and height available to the desktop in pixels.\nValue: WIDTHxHEIGHT with a lowercase x. Width is 1200 through 3840 and height is 768 through 2160, inclusive.\nIf omitted: Use 1440x900.\nConditions: Browser scaling and letterboxing can change apparent size. View the actual desktop and main-window dimensions in the session's geometry.json.\nExample: 1280x800 requests a 1280 by 800 pixel virtual desktop.",
          "taffish:cli": {
            "origin": "local",
            "long": "--geometry"
          },
          "taffish:nativeDefault": {
            "doc": "Use 1440x900."
          }
        },
        {
          "id": "bind_address",
          "label": "HTTP bind address",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--bind-address",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the address where the noVNC HTTP bridge listens.\nValue: 127.0.0.1 for loopback, or 0.0.0.0 for the container's interfaces.\nIf omitted: Listen on 0.0.0.0 inside the environment.\nConditions: For Docker/Podman, bind the host-side port mapping to 127.0.0.1. For Apptainer on a shared host network set this option to 127.0.0.1. The desktop HTTP service is unauthenticated.\nExample: 127.0.0.1 keeps the HTTP listener on loopback in a shared network namespace.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bind-address"
          },
          "taffish:nativeDefault": {
            "doc": "Listen on 0.0.0.0 inside the environment."
          }
        },
        {
          "id": "url_host",
          "label": "Hostname in the displayed URL",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--url-host",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Choose the host text printed in the browser link.\nValue: One nonempty host string using ASCII letters, digits, periods, underscores or hyphens.\nIf omitted: Print 127.0.0.1.\nConditions: Changing the displayed hostname does not configure a listening address, DNS, or host-port forwarding.\nExample: localhost prints a loopback hostname in the alternate-port example.",
          "taffish:cli": {
            "origin": "local",
            "long": "--url-host"
          },
          "taffish:nativeDefault": {
            "doc": "Print 127.0.0.1."
          }
        },
        {
          "id": "startup_timeout",
          "label": "Startup deadline",
          "type": [
            "null",
            "double"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--startup-timeout"
          },
          "doc": "Purpose: Limit the time allowed for X and the supervised application to reach readiness.\nValue: A number of seconds from 1 through 300, including fractional values.\nIf omitted: Allow 180 seconds.\nConditions: The deadline starts during startup. A running desktop remains open until explicitly quit or stopped. Read diagnostic logs if startup expires.\nExample: 180.5 allows 180.5 seconds for startup.",
          "taffish:cli": {
            "origin": "local",
            "long": "--startup-timeout"
          },
          "taffish:nativeDefault": {
            "doc": "Allow 180 seconds."
          }
        }
      ],
      "stdout": "capture.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the starting, host URL, SSH, ready, stopping and stopped messages. Supervisor runtime faults can also appear here. A ready message confirms the local desktop and, when requested, a loaded network.",
          "outputBinding": {
            "glob": "capture.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Captured standard error",
          "type": "File",
          "doc": "Argument errors are written here with status 2. Runtime faults normally return 1 and may be reported on stdout. A healthy File > Quit returns 0. An interrupted session returns 130 for INT or 143 for TERM. Check the selected log directory for details.",
          "outputBinding": {
            "glob": "capture.stderr"
          }
        },
        {
          "id": "saved_sessions",
          "label": "Editable CYS sessions",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "Editable CYS sessions found in the job root or one level below it.",
          "outputBinding": {
            "glob": [
              "*.cys",
              "*/*.cys"
            ]
          }
        },
        {
          "id": "exported_images",
          "label": "PNG network images",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "PNG network images found in the job root or one level below it.",
          "outputBinding": {
            "glob": [
              "*.png",
              "*/*.png"
            ]
          }
        },
        {
          "id": "diagnostic_directories",
          "label": "Retained session directories",
          "type": {
            "type": "array",
            "items": "Directory"
          },
          "doc": "Retained session directories found in the job root or one level below it.",
          "outputBinding": {
            "glob": [
              "cytoscape-gui-*",
              "*/cytoscape-gui-*"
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
          "doc": "Read the starting, host URL, SSH, ready, stopping and stopped messages. Supervisor runtime faults can also appear here. A ready message confirms the local desktop and, when requested, a loaded network."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Argument errors are written here with status 2. Runtime faults normally return 1 and may be reported on stdout. A healthy File > Quit returns 0. An interrupted session returns 130 for INT or 143 for TERM. Check the selected log directory for details."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "The live desktop is accessed in a browser. Save/Open, the selected file format, arbitrary directories and output names are controlled in Cytoscape. Standard CWL collection covers the named file and directory patterns in the job root and one immediate subdirectory. Retrieve other files from the selected persistent path."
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
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
        },
        {
          "kind": "execution",
          "result": "pass",
          "scope": [
            "Closed-network linux/arm64 desktop, GML import, CYS save/reopen, PNG export and lifecycle. The session observer used the local Cytoscape API."
          ],
          "evidence": "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json",
          "date": "2026-11-30"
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
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Use a port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "port"
              }
            }
          },
          {
            "key": "vnc_port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "vnc_port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Use a port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "vnc_port"
              }
            }
          },
          {
            "key": "rest_port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "rest_port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "rest_port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Use a port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "rest_port"
              }
            }
          },
          {
            "key": "host_port-range",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "host_port"
                  },
                  "value": 1024
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "host_port"
                  },
                  "value": 65535
                }
              ]
            },
            "doc": "Use a port from 1024 through 65535.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "host_port"
              }
            }
          },
          {
            "key": "deadline",
            "severity": "error",
            "assert": {
              "op": "all",
              "args": [
                {
                  "op": "ge",
                  "ref": {
                    "input": "startup_timeout"
                  },
                  "value": 1
                },
                {
                  "op": "le",
                  "ref": {
                    "input": "startup_timeout"
                  },
                  "value": 300
                }
              ]
            },
            "doc": "Choose a startup time of 1 through 300 seconds.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "startup_timeout"
              }
            }
          },
          {
            "key": "bind-choice",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind_address"
                  },
                  "value": "0.0.0.0"
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "bind_address"
                  },
                  "value": "127.0.0.1"
                }
              ]
            },
            "doc": "Use one of the two supported HTTP bind addresses.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "bind_address"
              }
            }
          },
          {
            "key": "url-host-present",
            "severity": "error",
            "assert": {
              "op": "ne",
              "ref": {
                "input": "url_host"
              },
              "value": ""
            },
            "doc": "Supply a nonempty hostname for the printed URL.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "url_host"
              }
            }
          },
          {
            "key": "port-differs-vnc_port",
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
                        "input": "port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vnc_port"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "port"
                        },
                        {
                          "input": "vnc_port"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "port"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "vnc_port"
                        }
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "port"
                      },
                      "value": 5901
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vnc_port"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "vnc_port"
                      },
                      "value": 5800
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "vnc_port"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose distinct port and vnc_port listeners, including the native value for an omitted port.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "port-differs-rest_port",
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
                        "input": "port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest_port"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "port"
                        },
                        {
                          "input": "rest_port"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "port"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "rest_port"
                        }
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "port"
                      },
                      "value": 5902
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest_port"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "rest_port"
                      },
                      "value": 5800
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "rest_port"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose distinct port and rest_port listeners, including the native value for an omitted port.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "vnc_port-differs-rest_port",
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
                        "input": "vnc_port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest_port"
                      }
                    },
                    {
                      "op": "different",
                      "refs": [
                        {
                          "input": "vnc_port"
                        },
                        {
                          "input": "rest_port"
                        }
                      ]
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vnc_port"
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "rest_port"
                        }
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "vnc_port"
                      },
                      "value": 5902
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "vnc_port"
                        }
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest_port"
                      }
                    },
                    {
                      "op": "ne",
                      "ref": {
                        "input": "rest_port"
                      },
                      "value": 5901
                    }
                  ]
                },
                {
                  "op": "all",
                  "args": [
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "vnc_port"
                        }
                      }
                    },
                    {
                      "op": "not",
                      "arg": {
                        "op": "defined",
                        "ref": {
                          "input": "rest_port"
                        }
                      }
                    }
                  ]
                }
              ]
            },
            "doc": "Choose distinct vnc_port and rest_port listeners, including the native value for an omitted port.",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          }
        ],
        "scenarios": [
          {
            "key": "empty",
            "label": "Open an empty desktop",
            "doc": "Start with an empty network collection. In a terminal, wait for ready and open the displayed noVNC URL. Closing the browser tab leaves the desktop running. Use File > Quit in Cytoscape to end the session.",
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
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start with an empty network collection. In a terminal, wait for ready and open the displayed noVNC URL. Closing the browser tab leaves the desktop running. Use File > Quit in Cytoscape to end the session.",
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
                "key": "select-empty",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "network"
                    }
                  }
                },
                "doc": "Remove --network to open an empty desktop. If you want to load a network file at startup, choose the import task instead.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/blank/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "import",
            "label": "Open a local GML network",
            "doc": "Open a readable local GML file. The example metro.gml contains North, East, South and Depot. Its two directed edges connect North to East and East to South. Inspect the node and edge tables. If nodes overlap, select Layout > Grid Layout from the desktop.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [
              {
                "input": "network"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open a readable local GML file. The example metro.gml contains North, East, South and Depot. Its two directed edges connect North to East and East to South. Inspect the node and edge tables. If nodes overlap, select Layout > Grid Layout from the desktop.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "network"
                    },
                    "value": {
                      "class": "File",
                      "location": "metro.gml"
                    }
                  }
                ]
              },
              {
                "key": "graph-spaces",
                "doc": "Use a local GML file and output directory whose names contain spaces. When staging the spaced input basename with cwltool, enable its --relax-path-checks filename option. Use metro.gml with the default CWL filename policy.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "network"
                    },
                    "value": {
                      "class": "File",
                      "location": "metro line.gml"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "graph exports"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-import",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "network"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "graph"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/local-gml/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/graph-spaces/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "save",
            "label": "Save a session or export a network image",
            "doc": "Open the local graph and choose the persistent export directory. Use File > Save As to write metro.cys, or File > Export to write metro.png. Select the actual destination in the dialog. Starting the viewer leaves this directory without either output until you save. Reopening the CYS restores the network. Read node and edge counts in the network tables or from the saved session. PNG width and height describe the rendering and can differ between runs with the same graph.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [
              {
                "input": "network"
              },
              {
                "input": "outdir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Open the local graph and choose the persistent export directory. Use File > Save As to write metro.cys, or File > Export to write metro.png. Select the actual destination in the dialog. Starting the viewer leaves this directory without either output until you save. Reopening the CYS restores the network. Read node and edge counts in the network tables or from the saved session. PNG width and height describe the rendering and can differ between runs with the same graph.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "network"
                    },
                    "value": {
                      "class": "File",
                      "location": "metro.gml"
                    }
                  },
                  {
                    "ref": {
                      "input": "outdir"
                    },
                    "value": "exports"
                  },
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "logs"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-save",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "network"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "graph",
              "exports",
              "logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/save-network/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "reopen",
            "label": "Reopen a saved Cytoscape session",
            "doc": "Start an empty desktop and use File > Open to choose the existing metro.cys from a mounted directory. Keep --network omitted. This example requires the file saved in the Save task to be accessible to the operator. Choose the file inside Cytoscape after the launcher has started. After opening it, the saved example again has four nodes and two edges.",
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
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Start an empty desktop and use File > Open to choose the existing metro.cys from a mounted directory. Keep --network omitted. This example requires the file saved in the Save task to be accessible to the operator. Choose the file inside Cytoscape after the launcher has started. After opening it, the saved example again has four nodes and two edges.",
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
                "key": "select-reopen",
                "severity": "error",
                "assert": {
                  "op": "not",
                  "arg": {
                    "op": "defined",
                    "ref": {
                      "input": "network"
                    }
                  }
                },
                "doc": "Remove --network. To reopen a saved session, start the desktop first, then choose File > Open and select the session file.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "graph"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/reopen-session/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "logs",
            "label": "Keep desktop diagnostics",
            "doc": "Set a writable log parent. The printed private session directory holds individual component logs and geometry.json. A normal close removes the temporary profile. These diagnostics are independent of saving a CYS session.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "log_dir"
              },
              {
                "input": "startup_timeout"
              },
              {
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "port"
              },
              {
                "input": "host_port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "url_host"
              }
            ],
            "common": [
              {
                "input": "log_dir"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Set a writable log parent. The printed private session directory holds individual component logs and geometry.json. A normal close removes the temporary profile. These diagnostics are independent of saving a CYS session.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "log_dir"
                    },
                    "value": "session logs"
                  },
                  {
                    "ref": {
                      "input": "startup_timeout"
                    },
                    "value": 180.5
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-logs",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "log_dir"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session",
              "logs"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/private-logs/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "host-mapping",
            "label": "Connect through a different host port",
            "doc": "In Docker or Podman configure a loopback host mapping such as 127.0.0.1:15800:5800, keep the default internal port, and set --host-port 15800. In the example the printed URL uses localhost:15800. The CLI flags alone create no host mapping. For remote use, tunnel the published loopback port over SSH.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "host_port"
              },
              {
                "input": "url_host"
              },
              {
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [
              {
                "input": "host_port"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "In Docker or Podman configure a loopback host mapping such as 127.0.0.1:15800:5800, keep the default internal port, and set --host-port 15800. In the example the printed URL uses localhost:15800. The CLI flags alone create no host mapping. For remote use, tunnel the published loopback port over SSH.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "host_port"
                    },
                    "value": 15800
                  },
                  {
                    "ref": {
                      "input": "url_host"
                    },
                    "value": "localhost"
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-host-mapping",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "host_port"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/alternate-host/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          },
          {
            "key": "separate",
            "label": "Run another desktop on a shared host",
            "doc": "Choose unused HTTP, VNC and CyREST ports plus an unused X display. With Apptainer shared networking select loopback explicitly. The example requests a 1280x800 desktop on display :27 and HTTP port 15800. The isolated test exercised the same listener settings inside Docker.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "geometry"
              },
              {
                "input": "bind_address"
              },
              {
                "input": "network"
              },
              {
                "input": "outdir"
              },
              {
                "input": "log_dir"
              },
              {
                "input": "host_port"
              },
              {
                "input": "url_host"
              },
              {
                "input": "startup_timeout"
              }
            ],
            "common": [
              {
                "input": "port"
              },
              {
                "input": "vnc_port"
              },
              {
                "input": "rest_port"
              },
              {
                "input": "display"
              },
              {
                "input": "bind_address"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Choose unused HTTP, VNC and CyREST ports plus an unused X display. With Apptainer shared networking select loopback explicitly. The example requests a 1280x800 desktop on display :27 and HTTP port 15800. The isolated test exercised the same listener settings inside Docker.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "port"
                    },
                    "value": 15800
                  },
                  {
                    "ref": {
                      "input": "vnc_port"
                    },
                    "value": 15901
                  },
                  {
                    "ref": {
                      "input": "rest_port"
                    },
                    "value": 15902
                  },
                  {
                    "ref": {
                      "input": "display"
                    },
                    "value": ":27"
                  },
                  {
                    "ref": {
                      "input": "geometry"
                    },
                    "value": "1280x800"
                  },
                  {
                    "ref": {
                      "input": "bind_address"
                    },
                    "value": "127.0.0.1"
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
                      "op": "defined",
                      "ref": {
                        "input": "port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "vnc_port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "rest_port"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "display"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bind_address"
                      },
                      "value": "127.0.0.1"
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
                  "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "session"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/separate-display/audit/result.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "Read the starting, host URL, SSH, ready, stopping and stopped messages. Supervisor runtime faults can also appear here. A ready message confirms the local desktop and, when requested, a loaded network.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Argument errors are written here with status 2. Runtime faults normally return 1 and may be reported on stdout. A healthy File > Quit returns 0. An interrupted session returns 130 for INT or 143 for TERM. Check the selected log directory for details.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "session",
            "label": "Live desktop",
            "doc": "Open the displayed noVNC URL after ready. The browser shows the live application. Closing the tab leaves it running. Use File > Quit or interrupt the foreground session.",
            "kind": "side-effect",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "graph",
            "label": "Network and tables",
            "doc": "Read the node and edge tables inside Cytoscape. An empty desktop has no loaded networks. A saved CYS can restore networks, views and tables.",
            "kind": "side-effect",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "exports",
            "label": "Files saved or exported by the operator",
            "doc": "Save CYS for an editable session or export a PNG image. File names and timing are selected in Cytoscape. Check the save destination and any overwrite dialog. Lowercase .cys and .png files in the job root and one subdirectory are collected by CWL.",
            "kind": "file",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ]
          },
          {
            "key": "logs",
            "label": "Retained diagnostic directory",
            "doc": "Look for the printed cytoscape-gui-* directory under the requested parent. It contains process records and component logs. Karaf diagnostics, when present, are in karaf-data/log.",
            "kind": "directory",
            "quantity": "zero-or-more",
            "evidence": [
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/README.md",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/image-01/help/stdout",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/arguments-01/data/parser.json",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/source/package/docker/cytoscape-gui",
              "../../../../../../logs/bio/tools/cytoscape/3.10.5-r1/rev-1/native-01/result.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "log_dir"
              }
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "Numeric limits, different listener ports and the two bind addresses are represented. The supervisor checks character patterns, usable paths, GML import and endpoint availability. Browser connection, interactive Save/Open and host port forwarding require the operator."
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
