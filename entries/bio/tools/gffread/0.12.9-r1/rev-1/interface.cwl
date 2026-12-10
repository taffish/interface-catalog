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
  "taffish:entryBasis": "The fixed package exposes one application executable, gffread. The release help lists --add-hasCDS, but the 0.12.9 option parser rejects it as an invalid argument. The task forms expose the accepted options and distinguish wrapper queries from native diagnostics.",
  "taffish:app": {
    "repository": "https://github.com/taffish/gffread",
    "name": "gffread",
    "version": "0.12.9-r1",
    "command": "taf-gffread"
  },
  "$graph": [
    {
      "id": "#main",
      "class": "CommandLineTool",
      "label": "Choose a GffRead task",
      "doc": "Read the package guide and choose conversion, filtering, grouping, extraction or a finite input stream.",
      "baseCommand": [
        "taf-gffread",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The host prints the tagged package guide with wrapper controls.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "This host query does not use sample files or run a native analysis.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The host prints the tagged package guide with wrapper controls."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This host query does not use sample files or run a native analysis."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
        }
      ],
      "taffish:form": {
        "entry": {
          "kind": "navigation",
          "targets": [
            "#package-version",
            "#preview",
            "#native-version",
            "#native-help",
            "#native-long-help",
            "#annotations",
            "#loci",
            "#sequences",
            "#stdin",
            "#in-order",
            "#in-order-stdin"
          ]
        },
        "aliases": [],
        "groups": [],
        "rules": [],
        "scenarios": [
          {
            "key": "read",
            "label": "Choose a GffRead task",
            "doc": "Read the package guide and choose conversion, filtering, grouping, extraction or a finite input stream.",
            "kind": "navigation",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---help/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The host prints the tagged package guide with wrapper controls. This host query does not use sample files or run a native analysis.",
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
            "doc": "The host prints the tagged package guide with wrapper controls.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---help/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This host query does not use sample files or run a native analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---help/stdout"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#package-version",
      "class": "CommandLineTool",
      "label": "Identify the GffRead package",
      "doc": "Read the version of the TAFFISH packaging.",
      "baseCommand": [
        "taf-gffread",
        "--version"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The wrapper prints 0.12.9-r1 on stdout.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "This host query does not use sample files or run a native analysis.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The wrapper prints 0.12.9-r1 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This host query does not use sample files or run a native analysis."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify the GffRead package",
            "doc": "Read the version of the TAFFISH packaging.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The wrapper prints 0.12.9-r1 on stdout. This host query does not use sample files or run a native analysis.",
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
            "doc": "The wrapper prints 0.12.9-r1 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This host query does not use sample files or run a native analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/host---version/stdout"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#preview",
      "class": "CommandLineTool",
      "label": "Preview a GTF conversion",
      "doc": "Inspect one concrete backend invocation without executing the conversion.",
      "baseCommand": [
        "taf-gffread",
        "--compile",
        "gffread",
        "-T",
        "ann.gff3"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The generated command contains gffread -T ann.gff3 inside the image.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "This host query does not use sample files or run a native analysis.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The generated command contains gffread -T ann.gff3 inside the image."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "This host query does not use sample files or run a native analysis."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "label": "Preview a GTF conversion",
            "doc": "Inspect one concrete backend invocation without executing the conversion.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/result.json"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The generated command contains gffread -T ann.gff3 inside the image. This host query does not use sample files or run a native analysis.",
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
            "doc": "The generated command contains gffread -T ann.gff3 inside the image.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/result.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "This host query does not use sample files or run a native analysis.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/wrapper-01/result.json"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#native-version",
      "class": "CommandLineTool",
      "label": "Identify upstream GffRead",
      "doc": "Ask the packaged executable for its version.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "--version"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "Read the upstream version 0.12.9 on stdout.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "The native version query exits zero.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "Read the upstream version 0.12.9 on stdout."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The native version query exits zero."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "label": "Identify upstream GffRead",
            "doc": "Ask the packaged executable for its version.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/version/stdout"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "Read the upstream version 0.12.9 on stdout. The native version query exits zero.",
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
            "doc": "Read the upstream version 0.12.9 on stdout.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/version/stdout"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The native version query exits zero.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/version/stdout"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#native-help",
      "class": "CommandLineTool",
      "label": "Read native usage with -h",
      "doc": "Read the complete usage text emitted by the fixed executable.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "-h"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help leaves stdout empty.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read native usage with -h",
            "doc": "Read the complete usage text emitted by the fixed executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The native help leaves stdout empty. The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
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
            "doc": "The native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#native-long-help",
      "class": "CommandLineTool",
      "label": "Read native usage with --help",
      "doc": "Read the complete usage text emitted by the fixed executable.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "--help"
      ],
      "inputs": [],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The native help leaves stdout empty.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The native help leaves stdout empty."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed."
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
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "label": "Read native usage with --help",
            "doc": "Read the complete usage text emitted by the fixed executable.",
            "kind": "query",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "No sample file is needed for this query."
            },
            "inputs": [],
            "common": [],
            "suggestions": [],
            "rules": [],
            "results": [
              "stdout",
              "diagnostics"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/long-help/stderr"
            ],
            "examples": [
              {
                "key": "show",
                "doc": "The native help leaves stdout empty. The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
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
            "doc": "The native help leaves stdout empty.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/long-help/stderr"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "The full usage is on stderr. GffRead exits 1 and CWL reports the query as failed.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/docs/help.md",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/long-help/stderr"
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
      "stderr": ".gffread.stderr"
    },
    {
      "id": "#annotations",
      "class": "CommandLineTool",
      "label": "Convert, filter or report annotations",
      "doc": "Choose a conversion or selection task. This general named-file form also supports combining reviewed options.",
      "baseCommand": [
        "taf-gffread",
        "gffread"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Named annotations",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the selected annotation files in the listed order.\nValue: A list of GFF3, GTF, BED or TLF Files.\nIf omitted: At least one named input is required.\nConditions: For one-pass reading choose exactly one file with exons grouped by transcript. Use the separate stdin form for a stream.\nExample: ann.gff3"
        },
        {
          "id": "gtf",
          "label": "GTF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-T"
          },
          "doc": "Purpose: Write transcript features in GTF.\nValue: A switch with no value.\nIf omitted: Write simplified GFF3 by default.\nConditions: The same format is available as --gtf. The all-records -O mode rejects GTF.\nExample: Enable to obtain converted.gtf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--gtf"
          }
        },
        {
          "id": "bed",
          "label": "BED output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--bed"
          },
          "doc": "Purpose: Write transcript intervals as BED with exon blocks.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: BED uses zero-based starts and an exclusive end. On readback by this release, a transcript without CDS can acquire a CDS covering its exons. GTF and TLF preserved the tested coding states. -O rejects BED.\nExample: Enable to read blocks for tx1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        },
        {
          "id": "tlf",
          "label": "One line per transcript",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--tlf"
          },
          "doc": "Purpose: Write exon spans and CDS coordinates in a transcript-line-format record.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: This format uses semicolon-separated GFF attributes. -O cannot be used with TLF.\nExample: Enable for one line per transcript.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tlf"
          }
        },
        {
          "id": "table",
          "label": "Tabular report columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one field per requested attribute in a tab-separated report.\nValue: A comma-delimited list of attribute names or @ fields such as @id, @chr, @exons, @introns, @covlen and @cdslen.\nIf omitted: Write the selected annotation format.\nConditions: The native table has no header. Missing values can be dots. With FASTA outputs, selected fields other than @id can also appear in deflines.\nExample: @id,@chr,@numexons",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "in_bed",
          "label": "Interpret input as BED",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--in-bed"
          },
          "doc": "Purpose: Parse records as BED even when the name has a different suffix.\nValue: A switch with no value.\nIf omitted: A .bed suffix can select this reader automatically.\nConditions: Supply BED12 blocks to represent multiple exons. A BED written from noncoding transcripts by this release can be read back as coding. Explicit format selection also works on stdin.\nExample: Enable for bed-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-bed"
          }
        },
        {
          "id": "in_tlf",
          "label": "Interpret input as TLF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--in-tlf"
          },
          "doc": "Purpose: Read exons and CDS from transcript-line attributes.\nValue: A switch with no value.\nIf omitted: A .tlf suffix can select this reader automatically.\nConditions: Use this option for a finite TLF stream or a differently named input file.\nExample: Enable for flat-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-tlf"
          }
        },
        {
          "id": "all_records",
          "label": "Keep other feature types",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-O"
          },
          "doc": "Purpose: Include non-transcript records such as genes and regions.\nValue: A switch with no value.\nIf omitted: Process transcripts by default.\nConditions: The native program rejects -O with GTF, BED or TLF output. The input-order reader handles transcripts only.\nExample: Enable on ann.gff3 to retain the landmark region.",
          "taffish:cli": {
            "origin": "local",
            "short": "-O"
          }
        },
        {
          "id": "keep_genes",
          "label": "Preserve gene records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--keep-genes"
          },
          "doc": "Purpose: Keep gene features in normal transcript-only processing.\nValue: A switch with no value.\nIf omitted: Gene rows normally disappear in transcript-only output.\nConditions: For genes with children, inspect Parent relationships and the retained gene IDs.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-genes"
          }
        },
        {
          "id": "comments",
          "label": "Preserve GFF3 comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--keep-comments"
          },
          "doc": "Purpose: Keep input comment and sequence-region lines when supported.\nValue: A switch with no value.\nIf omitted: Write the generated GFF3 version and invocation header.\nConditions: For GFF3 input and output. Other formats have different headers.\nExample: Enable to retain the local fixture comment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-comments"
          }
        },
        {
          "id": "full_attrs",
          "label": "Keep feature attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-F"
          },
          "doc": "Purpose: Retain non-exon GFF attributes whenever present.\nValue: A switch with no value.\nIf omitted: Use the simplified attribute set.\nConditions: Required explicitly by --keep-exon-attrs. A missing -F causes a diagnostic and an early exit with status zero.\nExample: Enable to keep Name, note and color.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "exon_attrs",
          "label": "Keep attributes on individual exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--keep-exon-attrs"
          },
          "doc": "Purpose: Preserve per-exon and CDS attributes without reducing redundant values.\nValue: A switch with no value.\nIf omitted: Use normal attribute reduction.\nConditions: Supply -F as well.\nExample: Enable with -F to retain evidence on exon rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-exon-attrs"
          }
        },
        {
          "id": "gather_attrs",
          "label": "Move exon attributes to the parent",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-G"
          },
          "doc": "Purpose: Gather exon attributes at transcript level for GFF3.\nValue: A switch with no value.\nIf omitted: Use the attribute placement selected by the other flags.\nConditions: This switch also enables full attribute loading internally.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "attrs",
          "label": "Select attributes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--attrs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit emitted attributes to a list of names.\nValue: Comma-separated attribute names.\nIf omitted: Use the default attribute policy.\nConditions: Structural IDs and Parent links can remain. The tagged implementation activates the list filter only when it contains more than one name.\nExample: Name,color",
          "taffish:cli": {
            "origin": "local",
            "long": "--attrs"
          }
        },
        {
          "id": "decode",
          "label": "Decode escaped attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-D"
          },
          "doc": "Purpose: Decode URL-encoded characters in annotation attributes.\nValue: A switch with no value.\nIf omitted: Retain the default encoding behavior.\nConditions: Use retained attributes to inspect the difference. Output formatting can escape characters again.\nExample: Enable together with -F on a percent-encoded Name.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "ignore_locus",
          "label": "Ignore input locus annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--ignore-locus"
          },
          "doc": "Purpose: Drop existing locus annotations during reading.\nValue: A switch with no value.\nIf omitted: Keep the normal interpretation of input locus features.\nConditions: This applies to input annotations. Loci produced by a new clustering pass form separate output.\nExample: Enable on locus.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-locus"
          }
        },
        {
          "id": "force_exons",
          "label": "Represent leaf features as exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--force-exons"
          },
          "doc": "Purpose: Treat the lowest-level features as exons during loading and printing.\nValue: A switch with no value.\nIf omitted: Use the source feature hierarchy.\nConditions: The printed feature set depends on the chosen format.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-exons"
          }
        },
        {
          "id": "gene_to_exon",
          "label": "Treat standalone genes as transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--gene2exon"
          },
          "doc": "Purpose: Allow an isolated gene to acquire an exon spanning its coordinates.\nValue: A switch with no value.\nIf omitted: Keep ordinary gene handling.\nConditions: Use preserved genes or -O when inspecting the resulting hierarchy.\nExample: Enable with -O on orphans.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2exon"
          }
        },
        {
          "id": "adopt",
          "label": "Assign an enclosing gene",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--t-adopt"
          },
          "doc": "Purpose: Look for a containing or overlapping gene when a transcript has no explicit parent.\nValue: A switch with no value.\nIf omitted: Honor explicit parents without this search.\nConditions: A compatible gene must be available in the loaded annotation.\nExample: Enable with --keep-genes for orphan.",
          "taffish:cli": {
            "origin": "local",
            "long": "--t-adopt"
          }
        },
        {
          "id": "merge_close",
          "label": "Merge very close exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-Z"
          },
          "doc": "Purpose: Merge neighboring exons separated by an intron shorter than four bases.\nValue: A switch with no value.\nIf omitted: Leave normal exon boundaries intact.\nConditions: Inspect the affected transcript because exon count and intervals may change.\nExample: Enable on close.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Z"
          }
        },
        {
          "id": "ensembl",
          "label": "Read Ensembl-style annotation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-L"
          },
          "doc": "Purpose: Apply Ensembl ID and biotype processing during conversion.\nValue: A switch with no value.\nIf omitted: Retain ordinary IDs and parsing rules.\nConditions: Version attributes in GTF can become ID suffixes. A transcript still needs usable annotated features.\nExample: Enable on versioned.gtf to obtain ENST001.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "add_description",
          "label": "Request reference descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-A"
          },
          "doc": "Purpose: Request description fields associated with -s.\nValue: A switch with no value.\nIf omitted: Keep the usual annotation attributes.\nConditions: The switch is parsed, but the test annotation showed no added descr attribute. Confirm the output for your record type.\nExample: Enable with sizes.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "sizes",
          "label": "Sequence metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 23,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply reference names, lengths and descriptions.\nValue: A tab-delimited text file with name, length and description columns.\nIf omitted: Load no separate metadata table.\nConditions: Names must match the relevant records. This is distinct from the reference order used by --sort-by.\nExample: sizes.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "rename",
          "label": "Reference name mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace named references when writing output.\nValue: Two whitespace-delimited columns with original and replacement names.\nIf omitted: Keep the input reference names.\nConditions: References absent from the table keep their original name. Coordinate filters see translated IDs.\nExample: map.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "sort_alpha",
          "label": "Alphabetical reference order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--sort-alpha"
          },
          "doc": "Purpose: Order output references alphabetically.\nValue: A switch with no value.\nIf omitted: Keep their encounter order by default.\nConditions: Cannot be combined with --sort-by. The input-order reader disables batch sorting.\nExample: Enable to put refA before refB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-alpha"
          }
        },
        {
          "id": "sort_by",
          "label": "Reference order file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--sort-by",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the supplied reference list to establish sequence order.\nValue: A text file, preferably one reference name per line in the desired order.\nIf omitted: Use encounter order unless alphabetical sorting is requested.\nConditions: The native loader tokenizes whitespace, commas and semicolons. The native program rejects concurrent --sort-alpha.\nExample: order.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-by"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Report duplicate IDs, discarded records and other loader messages when applicable.\nValue: A switch with no value.\nIf omitted: Use ordinary native diagnostics.\nConditions: Native -E is equivalent. At the top level taf-gffread -v is the host version query. These forms explicitly call gffread first.\nExample: Enable to see the native command and loading diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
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
            "position": 28,
            "prefix": "--debug"
          },
          "doc": "Purpose: Pass the additional debug mode accepted by the fixed parser.\nValue: A switch with no value.\nIf omitted: Leave the debug flag unset.\nConditions: This build produced no separate data product for this switch; use -v for observable loader diagnostics.\nExample: Enable together with native verbosity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "merge",
          "label": "Collapse redundant transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-M"
          },
          "doc": "Purpose: Cluster transcripts into loci and choose representatives of redundant models.\nValue: A switch with no value.\nIf omitted: Skip collapsing. --cluster-only can group without removing models.\nConditions: Also spelled --merge. The default collapse uses matching intron chains and compatible contained boundaries.\nExample: Enable on merge.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--merge"
          }
        },
        {
          "id": "cluster",
          "label": "Group without collapsing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--cluster-only"
          },
          "doc": "Purpose: Emit locus records while retaining duplicate transcripts.\nValue: A switch with no value.\nIf omitted: No locus grouping unless another grouping option applies.\nConditions: Overrides collapsing when both modes are set. -K, -Q and -Y are rejected with this mode.\nExample: Enable to retain outer and inside.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cluster-only"
          }
        },
        {
          "id": "contained",
          "label": "Collapse contained intron chains",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-K"
          },
          "doc": "Purpose: Treat a matching subset of a longer intron chain as redundant.\nValue: A switch with no value.\nIf omitted: Require a matching complete chain in normal merge mode.\nConditions: Requires -M/--merge and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K"
          }
        },
        {
          "id": "cset",
          "label": "Collapse contained single-exon transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--cset"
          },
          "doc": "Purpose: Treat a single exon wholly contained in a multi-exon transcript exon as redundant.\nValue: A switch with no value.\nIf omitted: Use normal single-exon comparison.\nConditions: Requires -K during merge.\nExample: Enable with -M and -K.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cset"
          }
        },
        {
          "id": "relaxed",
          "label": "Relax boundary containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-Q"
          },
          "doc": "Purpose: Compare introns without requiring the same outer boundary containment.\nValue: A switch with no value.\nIf omitted: Use normal merge containment.\nConditions: Requires -M and is rejected with --cluster-only. Single-exon comparison uses the native overlap criterion.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "opposite_single",
          "label": "Collapse overlapping single-exon models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-Y"
          },
          "doc": "Purpose: Broaden single-exon collapsing to overlaps on either strand.\nValue: A switch with no value.\nIf omitted: Use the standard single-exon comparison.\nConditions: Implies relaxed containment. Requires -M and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Y"
          }
        },
        {
          "id": "coverage",
          "label": "Report exonic coverage by strand",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--cov-info"
          },
          "doc": "Purpose: Report the union of covered exonic bases within the clustered loci.\nValue: A switch with no value.\nIf omitted: Skip the coverage report.\nConditions: Writes counts to stdout. The input-order streaming mode disables coverage. Use -o when also requesting named annotation records.\nExample: Enable for per-strand totals.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov-info"
          }
        },
        {
          "id": "reference",
          "label": "Genomic FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 47,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the genomic bases matched by annotation reference names.\nValue: A readable multi-FASTA, optionally with a matching adjacent .fai.\nIf omitted: No genome is opened.\nConditions: Use this or the paired-index input for sequence extraction and coding or splice checks. Without an index the native program can create one beside the FASTA or in the working directory.\nExample: reference.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "index",
          "label": "Genomic FASTA index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 48,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open an existing .fa.fai and its matching .fa file.\nValue: An index named NAME.fa.fai staged with NAME.fa.\nIf omitted: No genome is opened through an index path.\nConditions: The staged companion must contain the exact reference bytes used to build the index. For other FASTA suffixes, select the primary FASTA with its optional adjacent index.\nExample: reference.fa.fai",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.fa",
              "required": true
            }
          ]
        },
        {
          "id": "reference_dir",
          "label": "Per-reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 49,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pass the advertised directory of one FASTA per reference.\nValue: A directory containing files named for the annotation references.\nIf omitted: Do not open a reference directory.\nConditions: The tested release returned an empty span FASTA and failed spliced/CDS extraction on matching directory files. Use a multi-FASTA for sequence-dependent tasks. A table that uses only annotation coordinates succeeds.\nExample: wrapped-refs",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "valid_cds",
          "label": "Filter internal coding stops",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-V"
          },
          "doc": "Purpose: Discard annotated CDS records with an in-frame stop.\nValue: A switch with no value.\nIf omitted: Skip internal-stop filtering.\nConditions: Requires a genomic reference. Noncoding transcripts can pass this test unless -C is also selected.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "complete_cds",
          "label": "Require complete annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-J"
          },
          "doc": "Purpose: Check start, terminal stop and internal stops for annotated coding models.\nValue: A switch with no value.\nIf omitted: Skip completeness filtering.\nConditions: Implies -V and requires a genomic reference. This build can retain noncoding transcripts, so add -C for a coding-only report.\nExample: Enable with -C on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-J"
          }
        },
        {
          "id": "phase",
          "label": "Try other CDS phases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "-H"
          },
          "doc": "Purpose: Allow phase adjustment during the in-frame-stop check.\nValue: A switch with no value.\nIf omitted: Use the annotated CDS phase.\nConditions: Takes effect during -V checking or when -J invokes it.\nExample: Enable with -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "both_strands",
          "label": "Check the other strand of a single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "-B"
          },
          "doc": "Purpose: Consider the opposite strand when checking eligible single-exon coding transcripts.\nValue: A switch with no value.\nIf omitted: Use the annotated strand.\nConditions: Intended with -V and a genomic reference.\nExample: Enable with -V on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "splice",
          "label": "Filter noncanonical splice sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "-N"
          },
          "doc": "Purpose: Discard multi-exon records with a disallowed donor/acceptor pair.\nValue: A switch with no value.\nIf omitted: Do not inspect intron boundary bases.\nConditions: Requires a matching genome. Accepted pairs include GT-AG, GC-AG and AT-AC.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "cds_attrs",
          "label": "Annotate coding status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "-P"
          },
          "doc": "Purpose: Add status attributes describing coding completeness or internal stops.\nValue: A switch with no value.\nIf omitted: Do not add coding-status attributes.\nConditions: Supply reference bases when processing coding records. Inspect attributes such as partialness or InFrameStop in the output GFF3.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "adjust",
          "label": "Adjust annotated stop coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--adj-stop"
          },
          "doc": "Purpose: Allow native stop-coordinate adjustment and coding-status annotation.\nValue: A switch with no value.\nIf omitted: Keep normal annotated stop coordinates.\nConditions: Enables -P. Supply genomic bases and inspect the reported CDS coordinates and attributes.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adj-stop"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 57,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "dup",
          "label": "Redundancy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 58,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write discarded-transcript to retained-transcript mappings.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the duplicate mapping report.\nConditions: Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: duplicates.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 59,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "spliced",
          "label": "Spliced transcript FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 60,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write exon-joined transcript sequences in transcript orientation.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip spliced FASTA.\nConditions: Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: exons.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "span",
          "label": "Genomic transcript-span FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 61,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the genomic interval spanning the transcript, including introns.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip whole-span FASTA.\nConditions: Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: span.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "cds",
          "label": "Coding FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 62,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the spliced coding bases for records with annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip CDS FASTA.\nConditions: Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: cds.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "protein",
          "label": "Translated FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 63,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the native translation of annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip protein FASTA.\nConditions: Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "padding",
          "label": "Flank bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--w-add"
          },
          "doc": "Purpose: Extend a spliced transcript or whole-span sequence at both outer boundaries.\nValue: An integer number of additional bases at each end.\nIf omitted: Use no additional flanking bases.\nConditions: Requires an active -w or -u destination. Extension is limited by available reference sequence.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-add"
          }
        },
        {
          "id": "no_cds_def",
          "label": "Omit CDS span from transcript headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--w-nocds"
          },
          "doc": "Purpose: Suppress the CDS annotation in -w FASTA deflines.\nValue: A switch with no value.\nIf omitted: Allow the CDS interval to appear in the transcript header.\nConditions: Applies to -w.\nExample: Enable with spliced transcript FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-nocds"
          }
        },
        {
          "id": "coordinates",
          "label": "Add exon coordinates to FASTA headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "-W"
          },
          "doc": "Purpose: Add exon coordinates projected onto the spliced sequence.\nValue: A switch with no value.\nIf omitted: Use shorter FASTA deflines.\nConditions: Applies to transcript, CDS and protein FASTA outputs where available.\nExample: Enable together with -w or -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-W"
          }
        },
        {
          "id": "star",
          "label": "Use an asterisk for stop codons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "-S"
          },
          "doc": "Purpose: Write an internal stop as * in translated FASTA.\nValue: A switch with no value.\nIf omitted: Use a dot for an internal stop.\nConditions: Applies to -y. A terminal stop can still be trimmed.\nExample: Enable for peptides.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "sources"
              }
            ]
          },
          {
            "key": "annotation-format",
            "label": "Annotation format",
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "all_records"
              },
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "sort_alpha"
              },
              {
                "input": "sort_by"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "loci",
            "label": "Loci",
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              }
            ]
          },
          {
            "key": "reference-and-coding-checks",
            "label": "Reference and coding checks",
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "annotation-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Select at least one named annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-index",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "index"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "index-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "index"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "sequence-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "index"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_dir"
                  }
                }
              ]
            },
            "doc": "Select a matching reference for genomic sequence checks, annotated coding status or FASTA export.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "valid_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "complete_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "splice"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cds_attrs"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "adjust"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                }
              ]
            }
          },
          {
            "key": "one-reference-order",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "sort_by"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "sort_alpha"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit order and alphabetical order cannot be requested together.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "all-features-format",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "bed"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "tlf"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "The native all-records mode rejects GTF, BED or TLF output.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "all_records"
              },
              "value": true
            }
          },
          {
            "key": "exon-attributes",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "full_attrs"
              },
              "value": true
            },
            "doc": "The native loader requires explicit -F to preserve per-exon attributes.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "exon_attrs"
              },
              "value": true
            }
          },
          {
            "key": "collapse-required",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            },
            "doc": "The collapse refinements require -M or --merge.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "collapse-not-cluster-only",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "cluster"
                },
                "value": true
              }
            },
            "doc": "The three collapse refinements are rejected with --cluster-only.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "contained-single",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "contained"
              },
              "value": true
            },
            "doc": "--cset requires the -K contained-chain option.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "cset"
              },
              "value": true
            }
          },
          {
            "key": "padding-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                }
              ]
            },
            "doc": "Flanking bases require a spliced or genomic-span FASTA destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "padding"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "convert",
            "label": "Convert annotation records",
            "doc": "Read a named GFF3 or GTF and inspect the converted feature hierarchy.",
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
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write simplified GFF3 from the named annotation.",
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
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "multiple",
                "doc": "Read two named annotations in order and retain records from both.",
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
                        "location": "ann.gff3"
                      },
                      {
                        "class": "File",
                        "location": "other.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "named-space",
                "doc": "Keep spaces in the staged annotation name and in the output basename.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "annotation output.gff3"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "annotation set.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gff-explicit-stdout",
                "doc": "Select stdout explicitly for the record stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-convert",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "gtf",
            "label": "Export GTF",
            "doc": "Convert features to GTF and inspect coordinate and transcript attributes.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "sources"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "gtf"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write GTF records to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gtf-file",
                "doc": "Write the converted annotation to a named GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "converted.gtf"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-gtf",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "gtf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "bed",
            "label": "Export BED",
            "doc": "Read the zero-based starts and exon blocks in a transcript BED.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "bed"
              },
              {
                "input": "sources"
              },
              {
                "input": "gtf"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "bed"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Export the GFF3 transcripts as BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bed",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "bed"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "tlf",
            "label": "Export one line per transcript",
            "doc": "Read the exon list and optional CDS attributes on each TLF record.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "tlf"
              },
              {
                "input": "sources"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "tlf"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Export transcript-line format.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "tlf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tlf",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "tlf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "read-bed",
            "label": "Read block BED",
            "doc": "Read BED blocks as a transcript structure.",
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
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Recognize an input ending in .bed.",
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
                        "location": "ann.bed"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "bed-force",
                "doc": "Read BED from a .txt file and emit GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_bed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "bed-as-text.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-bed",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "read-tlf",
            "label": "Read transcript-line format",
            "doc": "Read exon coordinates carried in TLF attributes.",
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
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Recognize the .tlf input suffix.",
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
                        "location": "ann.tlf"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "tlf-force",
                "doc": "Force the TLF reader before outputting BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_tlf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "flat-as-text.txt"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-read-tlf",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "table",
            "label": "Select tabular columns",
            "doc": "Choose native @ fields and named attributes. The tabular result has no header.",
            "kind": "analysis",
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
                "input": "sources"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              },
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "table"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read reference, strand, introns and exonic or CDS lengths.",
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
                    "value": "@id,@chr,@start,@end,@strand,@numexons,@introns,@covlen,@cdslen"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "table-file",
                "doc": "Write IDs, gene IDs and color attributes to a named TSV.",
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
                    "value": "@id,@geneid,color"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "rows.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "dir-table",
                "doc": "Read annotation-derived CDS lengths with a directory argument. The table calculation does not consume genome bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference_dir"
                    },
                    "value": {
                      "class": "Directory",
                      "location": "wrapped-refs"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "@id,@cdslen"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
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
                        "input": "sources"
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
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "annotation-content",
            "label": "Choose features and retain annotation details",
            "doc": "Retain features, parent links, selected attributes or input comments.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "all_records"
              },
              {
                "input": "sources"
              },
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ],
            "common": [
              {
                "input": "all_records"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Include the gene and landmark features.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "all_records"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "comments",
                "doc": "Retain the fixture comment and sequence-region declarations.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "comments"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "genes",
                "doc": "Keep explicit gene records in the transcript view.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "keep_genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "attrs",
                "doc": "Select Name and color.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "full_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "attrs"
                    },
                    "value": "Name,color"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "attr-one",
                "doc": "Inspect the release's single-name attribute-list behavior.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "full_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "attrs"
                    },
                    "value": "color"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "exon-attrs",
                "doc": "Retain attributes on individual exons.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "full_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "exon_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "gather",
                "doc": "Collect exon attributes at transcript level.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gather_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "decode",
                "doc": "Inspect decoded attribute values.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "full_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "decode"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "force-exons",
                "doc": "Treat terminal features as exons.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "force_exons"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "ignore-locus",
                "doc": "Remove a previous locus annotation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ignore_locus"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "full_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "locus.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "merge-close-exons",
                "doc": "Join nearby exon intervals.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge_close"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "close.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "split-genes",
                "doc": "Represent a standalone gene with a spanning exon.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gene_to_exon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "all_records"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "orphans.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "adopt",
                "doc": "Find an enclosing gene for an orphan transcript.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "adopt"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "keep_genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "orphans.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotation-content",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "ensembl",
            "label": "Convert versioned Ensembl-style IDs",
            "doc": "Read version attributes from a GTF with explicit transcript and exon features.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "ensembl"
              },
              {
                "input": "sources"
              },
              {
                "input": "all_records"
              },
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ],
            "common": [
              {
                "input": "ensembl"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the transcript and gene version suffixes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ensembl"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "versioned.gtf"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "versioned-genes",
                "doc": "Retain versioned genes as well as transcripts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "ensembl"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "keep_genes"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "versioned.gtf"
                      }
                    ]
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
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "ensembl"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "filter",
            "label": "Filter by IDs, exon structure or length",
            "doc": "Select records from the interpreted annotation and inspect which IDs remain.",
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
                "input": "sources"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ],
            "common": [
              {
                "input": "ids"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep listed IDs.",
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
                    "value": {
                      "class": "File",
                      "location": "ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "filter-nids",
                "doc": "Omit the listed transcript.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "nids"
                    },
                    "value": {
                      "class": "File",
                      "location": "exclude.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "both-ids",
                "doc": "Observe include-list precedence.",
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
                    "value": {
                      "class": "File",
                      "location": "ids.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "nids"
                    },
                    "value": {
                      "class": "File",
                      "location": "exclude.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "empty-ids",
                "doc": "Read the warning and retained records for an empty ID file.",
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
                    "value": {
                      "class": "File",
                      "location": "empty.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "no-match",
                "doc": "Inspect an empty selection for an absent ID.",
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
                    "value": {
                      "class": "File",
                      "location": "absent.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "multi-exon",
                "doc": "Keep transcripts with more than one exon.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "multi_exon"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "coding",
                "doc": "Keep transcripts with CDS.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coding"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "noncoding",
                "doc": "Keep noncoding transcripts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "noncoding"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "both-coding",
                "doc": "Inspect the empty result when both coding selections are enabled.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coding"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "noncoding"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "no-pseudo",
                "doc": "Remove records recognized as pseudogene-like.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "no_pseudo"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "min-length",
                "doc": "Filter using spliced transcript length.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "min_length"
                    },
                    "value": 15
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "max-intron",
                "doc": "Discard models whose intron exceeds nine bases.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "max_intron"
                    },
                    "value": 9
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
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
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "region",
            "label": "Filter a reference interval",
            "doc": "Use reference coordinates to test overlap or full containment.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "region"
              },
              {
                "input": "sources"
              },
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ],
            "common": [
              {
                "input": "region"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep transcripts overlapping the interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "refB:15-30"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "region-within",
                "doc": "Require the transcript to fit wholly within the interval.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "refB:15-30"
                  },
                  {
                    "ref": {
                      "input": "within"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "region-strand",
                "doc": "Restrict to the negative-strand transcript on refA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "region"
                    },
                    "value": "-refA:30-45"
                  },
                  {
                    "ref": {
                      "input": "within"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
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
                        "input": "sources"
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
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "junction-match",
            "label": "Select an exact splice junction",
            "doc": "Match the first and last intronic bases against annotated introns.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "jmatch"
              },
              {
                "input": "sources"
              },
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ],
            "common": [
              {
                "input": "jmatch"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Select refB intron 19 through 28.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "jmatch"
                    },
                    "value": "refB:19-28"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-junction-match",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "jmatch"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "order",
            "label": "Set order, source labels or diagnostics",
            "doc": "Choose annotation presentation or native loader diagnostics.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "sort_alpha"
              },
              {
                "input": "sources"
              },
              {
                "input": "all_records"
              },
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              },
              {
                "input": "sort_by"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ],
            "common": [
              {
                "input": "sort_alpha"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Sort reference names alphabetically.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sort_alpha"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "sort-list",
                "doc": "Apply an explicit sequence-name list.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "sort_by"
                    },
                    "value": {
                      "class": "File",
                      "location": "order.txt"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "map-ref",
                "doc": "Rename one reference and leave unmatched IDs intact.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "rename"
                    },
                    "value": {
                      "class": "File",
                      "location": "map.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "ref-info",
                "doc": "Supply sequence descriptions and inspect the actual record attributes.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "add_description"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sizes"
                    },
                    "value": {
                      "class": "File",
                      "location": "sizes.tsv"
                    }
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "track-tag",
                "doc": "Write a source label containing a space.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "track"
                    },
                    "value": "my track"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "verbose",
                "doc": "Read the native loader diagnostics.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "debug",
                "doc": "Pass the native debug switch together with verbosity.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "debug"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "verbose"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-order",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "junction-report",
            "label": "Report splice junctions",
            "doc": "Read reference, intronic start and end, strand and contributing IDs.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "junctions"
              },
              {
                "input": "sources"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "junctions"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write the junction report to a named file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "junctions"
                    },
                    "value": "junctions.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "junction-stdin-out",
                "doc": "Write the junction report to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "junctions"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "both-reports",
                "doc": "Keep both the named junction table and annotation records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "junctions"
                    },
                    "value": "junctions.tsv"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "records.gff3"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-junction-report",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "junctions"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "coding-check",
            "label": "Check coding and splice annotations against a reference",
            "doc": "Inspect the retained transcript IDs, updated attributes and CDS coordinates.",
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
                "input": "valid_cds"
              },
              {
                "input": "sources"
              },
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Filter annotated CDS with internal stops.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "valid_cds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "complete-cds",
                "doc": "Check complete coding models, allowing noncoding transcripts.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "complete_cds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "complete-coding",
                "doc": "Require both annotated CDS and completeness.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "coding"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "complete_cds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "canonical",
                "doc": "Check annotated intron boundary pairs.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "splice"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "cds-tags",
                "doc": "Annotate completeness and in-frame stops.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "cds_attrs"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "phase",
                "doc": "Try alternative phases when checking coding annotations.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "valid_cds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "phase"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "opposite",
                "doc": "Permit the other strand for single-exon checking.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "valid_cds"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "both_strands"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "adjust",
                "doc": "Inspect the stop-coordinate adjustment.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "adjust"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-coding-check",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-dup",
            "label": "Redundancy report",
            "doc": "Write discarded-transcript to retained-transcript mappings. Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dup"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dup"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "dup"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          },
          {
            "key": "named-spliced",
            "label": "Spliced transcript FASTA",
            "doc": "Write exon-joined transcript sequences in transcript orientation. Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "spliced"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "spliced"
            }
          },
          {
            "key": "named-span",
            "label": "Genomic transcript-span FASTA",
            "doc": "Write the genomic interval spanning the transcript, including introns. Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "span"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "span"
            }
          },
          {
            "key": "named-cds",
            "label": "Coding FASTA",
            "doc": "Write the spliced coding bases for records with annotated CDS. Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "cds"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "cds"
            }
          },
          {
            "key": "named-protein",
            "label": "Translated FASTA",
            "doc": "Write the native translation of annotated CDS. Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "protein"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "protein"
            }
          },
          {
            "key": "reference-index",
            "label": "Optional generated FASTA index",
            "doc": "Without an adjacent index the native reader can write a .fai in the working directory. Compare it with the FASTA used for that job.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "output": "products"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
      "id": "#loci",
      "class": "CommandLineTool",
      "label": "Group, collapse or measure exonic coverage",
      "doc": "Analyze overlapping transcript structures as loci. Select coverage to count the union of exons by strand.",
      "baseCommand": [
        "taf-gffread",
        "gffread"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Named annotations",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the selected annotation files in the listed order.\nValue: A list of GFF3, GTF, BED or TLF Files.\nIf omitted: At least one named input is required.\nConditions: For one-pass reading choose exactly one file with exons grouped by transcript. Use the separate stdin form for a stream.\nExample: ann.gff3"
        },
        {
          "id": "full_attrs",
          "label": "Keep feature attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-F"
          },
          "doc": "Purpose: Retain non-exon GFF attributes whenever present.\nValue: A switch with no value.\nIf omitted: Use the simplified attribute set.\nConditions: Required explicitly by --keep-exon-attrs. A missing -F causes a diagnostic and an early exit with status zero.\nExample: Enable to keep Name, note and color.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "sort_alpha",
          "label": "Alphabetical reference order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--sort-alpha"
          },
          "doc": "Purpose: Order output references alphabetically.\nValue: A switch with no value.\nIf omitted: Keep their encounter order by default.\nConditions: Cannot be combined with --sort-by. The input-order reader disables batch sorting.\nExample: Enable to put refA before refB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-alpha"
          }
        },
        {
          "id": "sort_by",
          "label": "Reference order file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 4,
            "prefix": "--sort-by",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the supplied reference list to establish sequence order.\nValue: A text file, preferably one reference name per line in the desired order.\nIf omitted: Use encounter order unless alphabetical sorting is requested.\nConditions: The native loader tokenizes whitespace, commas and semicolons. The native program rejects concurrent --sort-alpha.\nExample: order.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-by"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 5,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 6,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "merge",
          "label": "Collapse redundant transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-M"
          },
          "doc": "Purpose: Cluster transcripts into loci and choose representatives of redundant models.\nValue: A switch with no value.\nIf omitted: Skip collapsing. --cluster-only can group without removing models.\nConditions: Also spelled --merge. The default collapse uses matching intron chains and compatible contained boundaries.\nExample: Enable on merge.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--merge"
          }
        },
        {
          "id": "cluster",
          "label": "Group without collapsing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--cluster-only"
          },
          "doc": "Purpose: Emit locus records while retaining duplicate transcripts.\nValue: A switch with no value.\nIf omitted: No locus grouping unless another grouping option applies.\nConditions: Overrides collapsing when both modes are set. -K, -Q and -Y are rejected with this mode.\nExample: Enable to retain outer and inside.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cluster-only"
          }
        },
        {
          "id": "contained",
          "label": "Collapse contained intron chains",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-K"
          },
          "doc": "Purpose: Treat a matching subset of a longer intron chain as redundant.\nValue: A switch with no value.\nIf omitted: Require a matching complete chain in normal merge mode.\nConditions: Requires -M/--merge and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K"
          }
        },
        {
          "id": "cset",
          "label": "Collapse contained single-exon transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--cset"
          },
          "doc": "Purpose: Treat a single exon wholly contained in a multi-exon transcript exon as redundant.\nValue: A switch with no value.\nIf omitted: Use normal single-exon comparison.\nConditions: Requires -K during merge.\nExample: Enable with -M and -K.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cset"
          }
        },
        {
          "id": "relaxed",
          "label": "Relax boundary containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-Q"
          },
          "doc": "Purpose: Compare introns without requiring the same outer boundary containment.\nValue: A switch with no value.\nIf omitted: Use normal merge containment.\nConditions: Requires -M and is rejected with --cluster-only. Single-exon comparison uses the native overlap criterion.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "opposite_single",
          "label": "Collapse overlapping single-exon models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-Y"
          },
          "doc": "Purpose: Broaden single-exon collapsing to overlaps on either strand.\nValue: A switch with no value.\nIf omitted: Use the standard single-exon comparison.\nConditions: Implies relaxed containment. Requires -M and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Y"
          }
        },
        {
          "id": "coverage",
          "label": "Report exonic coverage by strand",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "--cov-info"
          },
          "doc": "Purpose: Report the union of covered exonic bases within the clustered loci.\nValue: A switch with no value.\nIf omitted: Skip the coverage report.\nConditions: Writes counts to stdout. The input-order streaming mode disables coverage. Use -o when also requesting named annotation records.\nExample: Enable for per-strand totals.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov-info"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 23,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "dup",
          "label": "Redundancy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 24,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write discarded-transcript to retained-transcript mappings.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the duplicate mapping report.\nConditions: Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: duplicates.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 25,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "sources"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "full_attrs"
              },
              {
                "input": "track"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "sort_alpha"
              },
              {
                "input": "sort_by"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "loci",
            "label": "Loci",
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "annotation-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Select at least one named annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "one-reference-order",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "sort_by"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "sort_alpha"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit order and alphabetical order cannot be requested together.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "collapse-required",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            },
            "doc": "The collapse refinements require -M or --merge.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "collapse-not-cluster-only",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "cluster"
                },
                "value": true
              }
            },
            "doc": "The three collapse refinements are rejected with --cluster-only.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "contained-single",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "contained"
              },
              "value": true
            },
            "doc": "--cset requires the -K contained-chain option.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "cset"
              },
              "value": true
            }
          }
        ],
        "scenarios": [
          {
            "key": "collapse",
            "label": "Collapse redundant transcripts",
            "doc": "Group the named models into loci and inspect retained models and the optional collapse map.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "dup"
              },
              {
                "input": "sources"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              },
              {
                "input": "out"
              },
              {
                "input": "junctions"
              }
            ],
            "common": [
              {
                "input": "merge"
              },
              {
                "input": "dup"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Record the mapping from inside to outer.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "duplicates.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "merge-short",
                "doc": "Also collapse contained chains and single-exon models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "contained"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cset"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "duplicates.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "merge-relaxed",
                "doc": "Relax terminal containment.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "relaxed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "duplicates.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "merge-any",
                "doc": "Allow broader single-exon overlaps.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "opposite_single"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "duplicates.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "dup-stdout",
                "doc": "Write the mapping to stdout and the locus records to a named GFF3.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "loci.gff3"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-collapse",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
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
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "group",
            "label": "Group without collapsing",
            "doc": "Inspect locus membership while keeping duplicate transcript models.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "cluster"
              },
              {
                "input": "sources"
              },
              {
                "input": "merge"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              }
            ],
            "common": [
              {
                "input": "cluster"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Keep all four transcript models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "cluster"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "merge-cluster",
                "doc": "Select both switches and observe that grouping preserves duplicates.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "cluster"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-group",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "cluster"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "coverage",
            "label": "Measure exonic coverage by strand",
            "doc": "Read union-of-exons base totals by strand across loci.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "coverage"
              },
              {
                "input": "sources"
              },
              {
                "input": "merge"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              }
            ],
            "common": [
              {
                "input": "coverage"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the coverage of overlapping models.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "coverage-file",
                "doc": "Save named locus records alongside the stdout counts.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "loci.gff3"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "merge.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "cov-original",
                "doc": "Read the positive and negative strand totals on the main fixture.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "coverage"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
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
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "eq",
                      "ref": {
                        "input": "coverage"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-dup",
            "label": "Redundancy report",
            "doc": "Write discarded-transcript to retained-transcript mappings. Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dup"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dup"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "dup"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
      "id": "#sequences",
      "class": "CommandLineTool",
      "label": "Extract transcript, genomic span, CDS or protein FASTA",
      "doc": "Supply annotation and matching genomic bases, then choose the desired FASTA files or streams.",
      "baseCommand": [
        "taf-gffread",
        "gffread"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Named annotations",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the selected annotation files in the listed order.\nValue: A list of GFF3, GTF, BED or TLF Files.\nIf omitted: At least one named input is required.\nConditions: For one-pass reading choose exactly one file with exons grouped by transcript. Use the separate stdin form for a stream.\nExample: ann.gff3"
        },
        {
          "id": "gtf",
          "label": "GTF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-T"
          },
          "doc": "Purpose: Write transcript features in GTF.\nValue: A switch with no value.\nIf omitted: Write simplified GFF3 by default.\nConditions: The same format is available as --gtf. The all-records -O mode rejects GTF.\nExample: Enable to obtain converted.gtf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--gtf"
          }
        },
        {
          "id": "bed",
          "label": "BED output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--bed"
          },
          "doc": "Purpose: Write transcript intervals as BED with exon blocks.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: BED uses zero-based starts and an exclusive end. On readback by this release, a transcript without CDS can acquire a CDS covering its exons. GTF and TLF preserved the tested coding states. -O rejects BED.\nExample: Enable to read blocks for tx1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        },
        {
          "id": "tlf",
          "label": "One line per transcript",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--tlf"
          },
          "doc": "Purpose: Write exon spans and CDS coordinates in a transcript-line-format record.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: This format uses semicolon-separated GFF attributes. -O cannot be used with TLF.\nExample: Enable for one line per transcript.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tlf"
          }
        },
        {
          "id": "table",
          "label": "Tabular report columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one field per requested attribute in a tab-separated report.\nValue: A comma-delimited list of attribute names or @ fields such as @id, @chr, @exons, @introns, @covlen and @cdslen.\nIf omitted: Write the selected annotation format.\nConditions: The native table has no header. Missing values can be dots. With FASTA outputs, selected fields other than @id can also appear in deflines.\nExample: @id,@chr,@numexons",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "in_bed",
          "label": "Interpret input as BED",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--in-bed"
          },
          "doc": "Purpose: Parse records as BED even when the name has a different suffix.\nValue: A switch with no value.\nIf omitted: A .bed suffix can select this reader automatically.\nConditions: Supply BED12 blocks to represent multiple exons. A BED written from noncoding transcripts by this release can be read back as coding. Explicit format selection also works on stdin.\nExample: Enable for bed-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-bed"
          }
        },
        {
          "id": "in_tlf",
          "label": "Interpret input as TLF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--in-tlf"
          },
          "doc": "Purpose: Read exons and CDS from transcript-line attributes.\nValue: A switch with no value.\nIf omitted: A .tlf suffix can select this reader automatically.\nConditions: Use this option for a finite TLF stream or a differently named input file.\nExample: Enable for flat-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-tlf"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "-v"
          },
          "doc": "Purpose: Report duplicate IDs, discarded records and other loader messages when applicable.\nValue: A switch with no value.\nIf omitted: Use ordinary native diagnostics.\nConditions: Native -E is equivalent. At the top level taf-gffread -v is the host version query. These forms explicitly call gffread first.\nExample: Enable to see the native command and loading diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 9,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 10,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "reference",
          "label": "Genomic FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 20,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the genomic bases matched by annotation reference names.\nValue: A readable multi-FASTA, optionally with a matching adjacent .fai.\nIf omitted: No genome is opened.\nConditions: Use this or the paired-index input for sequence extraction and coding or splice checks. Without an index the native program can create one beside the FASTA or in the working directory.\nExample: reference.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "index",
          "label": "Genomic FASTA index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 21,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open an existing .fa.fai and its matching .fa file.\nValue: An index named NAME.fa.fai staged with NAME.fa.\nIf omitted: No genome is opened through an index path.\nConditions: The staged companion must contain the exact reference bytes used to build the index. For other FASTA suffixes, select the primary FASTA with its optional adjacent index.\nExample: reference.fa.fai",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.fa",
              "required": true
            }
          ]
        },
        {
          "id": "reference_dir",
          "label": "Per-reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pass the advertised directory of one FASTA per reference.\nValue: A directory containing files named for the annotation references.\nIf omitted: Do not open a reference directory.\nConditions: The tested release returned an empty span FASTA and failed spliced/CDS extraction on matching directory files. Use a multi-FASTA for sequence-dependent tasks. A table that uses only annotation coordinates succeeds.\nExample: wrapped-refs",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "valid_cds",
          "label": "Filter internal coding stops",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 23,
            "prefix": "-V"
          },
          "doc": "Purpose: Discard annotated CDS records with an in-frame stop.\nValue: A switch with no value.\nIf omitted: Skip internal-stop filtering.\nConditions: Requires a genomic reference. Noncoding transcripts can pass this test unless -C is also selected.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "complete_cds",
          "label": "Require complete annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-J"
          },
          "doc": "Purpose: Check start, terminal stop and internal stops for annotated coding models.\nValue: A switch with no value.\nIf omitted: Skip completeness filtering.\nConditions: Implies -V and requires a genomic reference. This build can retain noncoding transcripts, so add -C for a coding-only report.\nExample: Enable with -C on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-J"
          }
        },
        {
          "id": "phase",
          "label": "Try other CDS phases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "-H"
          },
          "doc": "Purpose: Allow phase adjustment during the in-frame-stop check.\nValue: A switch with no value.\nIf omitted: Use the annotated CDS phase.\nConditions: Takes effect during -V checking or when -J invokes it.\nExample: Enable with -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "both_strands",
          "label": "Check the other strand of a single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 26,
            "prefix": "-B"
          },
          "doc": "Purpose: Consider the opposite strand when checking eligible single-exon coding transcripts.\nValue: A switch with no value.\nIf omitted: Use the annotated strand.\nConditions: Intended with -V and a genomic reference.\nExample: Enable with -V on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "splice",
          "label": "Filter noncanonical splice sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-N"
          },
          "doc": "Purpose: Discard multi-exon records with a disallowed donor/acceptor pair.\nValue: A switch with no value.\nIf omitted: Do not inspect intron boundary bases.\nConditions: Requires a matching genome. Accepted pairs include GT-AG, GC-AG and AT-AC.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "cds_attrs",
          "label": "Annotate coding status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-P"
          },
          "doc": "Purpose: Add status attributes describing coding completeness or internal stops.\nValue: A switch with no value.\nIf omitted: Do not add coding-status attributes.\nConditions: Supply reference bases when processing coding records. Inspect attributes such as partialness or InFrameStop in the output GFF3.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "adjust",
          "label": "Adjust annotated stop coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "--adj-stop"
          },
          "doc": "Purpose: Allow native stop-coordinate adjustment and coding-status annotation.\nValue: A switch with no value.\nIf omitted: Keep normal annotated stop coordinates.\nConditions: Enables -P. Supply genomic bases and inspect the reported CDS coordinates and attributes.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adj-stop"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 30,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "dup",
          "label": "Redundancy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 31,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write discarded-transcript to retained-transcript mappings.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the duplicate mapping report.\nConditions: Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: duplicates.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 32,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "spliced",
          "label": "Spliced transcript FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 33,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write exon-joined transcript sequences in transcript orientation.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip spliced FASTA.\nConditions: Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: exons.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "span",
          "label": "Genomic transcript-span FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 34,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the genomic interval spanning the transcript, including introns.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip whole-span FASTA.\nConditions: Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: span.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "cds",
          "label": "Coding FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 35,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the spliced coding bases for records with annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip CDS FASTA.\nConditions: Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: cds.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "protein",
          "label": "Translated FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 36,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the native translation of annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip protein FASTA.\nConditions: Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "padding",
          "label": "Flank bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "--w-add"
          },
          "doc": "Purpose: Extend a spliced transcript or whole-span sequence at both outer boundaries.\nValue: An integer number of additional bases at each end.\nIf omitted: Use no additional flanking bases.\nConditions: Requires an active -w or -u destination. Extension is limited by available reference sequence.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-add"
          }
        },
        {
          "id": "no_cds_def",
          "label": "Omit CDS span from transcript headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--w-nocds"
          },
          "doc": "Purpose: Suppress the CDS annotation in -w FASTA deflines.\nValue: A switch with no value.\nIf omitted: Allow the CDS interval to appear in the transcript header.\nConditions: Applies to -w.\nExample: Enable with spliced transcript FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-nocds"
          }
        },
        {
          "id": "coordinates",
          "label": "Add exon coordinates to FASTA headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "-W"
          },
          "doc": "Purpose: Add exon coordinates projected onto the spliced sequence.\nValue: A switch with no value.\nIf omitted: Use shorter FASTA deflines.\nConditions: Applies to transcript, CDS and protein FASTA outputs where available.\nExample: Enable together with -w or -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-W"
          }
        },
        {
          "id": "star",
          "label": "Use an asterisk for stop codons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-S"
          },
          "doc": "Purpose: Write an internal stop as * in translated FASTA.\nValue: A switch with no value.\nIf omitted: Use a dot for an internal stop.\nConditions: Applies to -y. A terminal stop can still be trimmed.\nExample: Enable for peptides.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "sources"
              }
            ]
          },
          {
            "key": "annotation-format",
            "label": "Annotation format",
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "track"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "verbose"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "reference-and-coding-checks",
            "label": "Reference and coding checks",
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "annotation-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1
            },
            "doc": "Select at least one named annotation.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-index",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "index"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "index-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "index"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "sequence-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "index"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_dir"
                  }
                }
              ]
            },
            "doc": "Select a matching reference for genomic sequence checks, annotated coding status or FASTA export.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "valid_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "complete_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "splice"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cds_attrs"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "adjust"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                }
              ]
            }
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "padding-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                }
              ]
            },
            "doc": "Flanking bases require a spliced or genomic-span FASTA destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "padding"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "spliced",
            "label": "Extract spliced transcripts",
            "doc": "Write strand-oriented exon-joined FASTA for eligible transcripts.",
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
                "input": "spliced"
              },
              {
                "input": "sources"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "spliced"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write transcript FASTA from a matched multi-FASTA reference.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "genome-unindexed",
                "doc": "Let the reader build an index for an unindexed FASTA.",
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
                      "location": "unindexed.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "fasta-stdout",
                "doc": "Read the transcript FASTA from stdout.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "fasta-and-records",
                "doc": "Write both FASTA and annotation.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "records.gff3"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "hide-cds",
                "doc": "Omit the CDS range in transcript headers.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "no_cds_def"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "padded",
                "doc": "Add flanking sequence to transcript ends.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "padded.fa"
                  },
                  {
                    "ref": {
                      "input": "padding"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-spliced",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "spliced"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "four-products",
            "label": "Export transcript, genomic span, CDS and protein",
            "doc": "Collect four different FASTAs from one set of annotated models.",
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
                "input": "spliced"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "span"
              },
              {
                "input": "sources"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "spliced"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "span"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect exon-joined sequences, genomic intervals, CDS and native translations separately.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "cds"
                    },
                    "value": "cds.fa"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": "protein.fa"
                  },
                  {
                    "ref": {
                      "input": "span"
                    },
                    "value": "span.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-four-products",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "spliced"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "span"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cds"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "protein"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "cds",
            "label": "Extract coding sequences",
            "doc": "Read the spliced coding sequence of each annotated coding transcript.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "unused",
              "doc": "Leave stdin unused for this task."
            },
            "inputs": [
              {
                "input": "index"
              },
              {
                "input": "cds"
              },
              {
                "input": "sources"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              },
              {
                "input": "reference"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "index"
              },
              {
                "input": "cds"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Supply a .fa.fai index with its matching .fa file.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.fai"
                    }
                  },
                  {
                    "ref": {
                      "input": "cds"
                    },
                    "value": "cds.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "fasta-only-cds",
                "doc": "Write CDS FASTA directly to stdout.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "cds"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "records-and-cds",
                "doc": "Write CDS to a named file while capturing GTF on stdout.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "cds"
                    },
                    "value": "cds.fa"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-cds",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "cds"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "protein",
            "label": "Extract translated proteins",
            "doc": "Write translated CDS, inspecting stop notation and optional coordinates.",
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
                "input": "protein"
              },
              {
                "input": "sources"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "protein"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read translated FASTA from stdout.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "annotate-pep",
                "doc": "Distinguish an internal stop from a trimmed terminal stop.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "star"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": "peptides.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "quality.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "fasta-headers",
                "doc": "Project exon coordinates onto FASTA deflines.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "coordinates"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "star"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "cds"
                    },
                    "value": "cds.fa"
                  },
                  {
                    "ref": {
                      "input": "protein"
                    },
                    "value": "protein.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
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
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "protein"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "span",
            "label": "Extract genomic transcript spans",
            "doc": "Read full genomic intervals including introns.",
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
                "input": "span"
              },
              {
                "input": "sources"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "span"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write reference-oriented spans on stdout.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "span"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "span-padding",
                "doc": "Include requested flanking bases.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "span"
                    },
                    "value": "span.fa"
                  },
                  {
                    "ref": {
                      "input": "padding"
                    },
                    "value": 2
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "index-unspliced",
                "doc": "Use the adjacent-index input for a named span FASTA.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": false
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "index"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa.fai"
                    }
                  },
                  {
                    "ref": {
                      "input": "span"
                    },
                    "value": "span.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-span",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "span"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "table-fasta",
            "label": "Append columns to FASTA headers",
            "doc": "Write the selected table fields and annotate transcript FASTA deflines.",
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
                "input": "table"
              },
              {
                "input": "spliced"
              },
              {
                "input": "out"
              },
              {
                "input": "sources"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "table"
              },
              {
                "input": "spliced"
              },
              {
                "input": "out"
              },
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect both the named table and the exon FASTA file.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "@id,@chr,@strand"
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "out"
                    },
                    "value": "rows.tsv"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "ann.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-table-fasta",
                "severity": "error",
                "assert": {
                  "op": "all",
                  "args": [
                    {
                      "op": "defined",
                      "ref": {
                        "input": "sources"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "table"
                      }
                    },
                    {
                      "op": "defined",
                      "ref": {
                        "input": "spliced"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-dup",
            "label": "Redundancy report",
            "doc": "Write discarded-transcript to retained-transcript mappings. Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dup"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dup"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "dup"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          },
          {
            "key": "named-spliced",
            "label": "Spliced transcript FASTA",
            "doc": "Write exon-joined transcript sequences in transcript orientation. Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "spliced"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "spliced"
            }
          },
          {
            "key": "named-span",
            "label": "Genomic transcript-span FASTA",
            "doc": "Write the genomic interval spanning the transcript, including introns. Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "span"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "span"
            }
          },
          {
            "key": "named-cds",
            "label": "Coding FASTA",
            "doc": "Write the spliced coding bases for records with annotated CDS. Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "cds"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "cds"
            }
          },
          {
            "key": "named-protein",
            "label": "Translated FASTA",
            "doc": "Write the native translation of annotated CDS. Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "protein"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "protein"
            }
          },
          {
            "key": "reference-index",
            "label": "Optional generated FASTA index",
            "doc": "Without an adjacent index the native reader can write a .fai in the working directory. Compare it with the FASTA used for that job.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "output": "products"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
      "id": "#stdin",
      "class": "CommandLineTool",
      "label": "Read an annotation from standard input",
      "doc": "Redirect a finite annotation, with batch grouping, sorting and filtering available.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "-"
      ],
      "inputs": [
        {
          "id": "stream",
          "label": "Finite annotation stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Send the complete staged annotation to standard input.\nValue: One GFF3/GTF, BED or TLF input file.\nIf omitted: This task requires a finite stream.\nConditions: Select --in-bed or --in-tlf for those formats without a named suffix. --stream separately changes record processing order.\nExample: ann.gff3"
        },
        {
          "id": "gtf",
          "label": "GTF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-T"
          },
          "doc": "Purpose: Write transcript features in GTF.\nValue: A switch with no value.\nIf omitted: Write simplified GFF3 by default.\nConditions: The same format is available as --gtf. The all-records -O mode rejects GTF.\nExample: Enable to obtain converted.gtf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--gtf"
          }
        },
        {
          "id": "bed",
          "label": "BED output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--bed"
          },
          "doc": "Purpose: Write transcript intervals as BED with exon blocks.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: BED uses zero-based starts and an exclusive end. On readback by this release, a transcript without CDS can acquire a CDS covering its exons. GTF and TLF preserved the tested coding states. -O rejects BED.\nExample: Enable to read blocks for tx1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        },
        {
          "id": "tlf",
          "label": "One line per transcript",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--tlf"
          },
          "doc": "Purpose: Write exon spans and CDS coordinates in a transcript-line-format record.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: This format uses semicolon-separated GFF attributes. -O cannot be used with TLF.\nExample: Enable for one line per transcript.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tlf"
          }
        },
        {
          "id": "table",
          "label": "Tabular report columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one field per requested attribute in a tab-separated report.\nValue: A comma-delimited list of attribute names or @ fields such as @id, @chr, @exons, @introns, @covlen and @cdslen.\nIf omitted: Write the selected annotation format.\nConditions: The native table has no header. Missing values can be dots. With FASTA outputs, selected fields other than @id can also appear in deflines.\nExample: @id,@chr,@numexons",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "in_bed",
          "label": "Interpret input as BED",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--in-bed"
          },
          "doc": "Purpose: Parse records as BED even when the name has a different suffix.\nValue: A switch with no value.\nIf omitted: A .bed suffix can select this reader automatically.\nConditions: Supply BED12 blocks to represent multiple exons. A BED written from noncoding transcripts by this release can be read back as coding. Explicit format selection also works on stdin.\nExample: Enable for bed-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-bed"
          }
        },
        {
          "id": "in_tlf",
          "label": "Interpret input as TLF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--in-tlf"
          },
          "doc": "Purpose: Read exons and CDS from transcript-line attributes.\nValue: A switch with no value.\nIf omitted: A .tlf suffix can select this reader automatically.\nConditions: Use this option for a finite TLF stream or a differently named input file.\nExample: Enable for flat-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-tlf"
          }
        },
        {
          "id": "all_records",
          "label": "Keep other feature types",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "-O"
          },
          "doc": "Purpose: Include non-transcript records such as genes and regions.\nValue: A switch with no value.\nIf omitted: Process transcripts by default.\nConditions: The native program rejects -O with GTF, BED or TLF output. The input-order reader handles transcripts only.\nExample: Enable on ann.gff3 to retain the landmark region.",
          "taffish:cli": {
            "origin": "local",
            "short": "-O"
          }
        },
        {
          "id": "keep_genes",
          "label": "Preserve gene records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--keep-genes"
          },
          "doc": "Purpose: Keep gene features in normal transcript-only processing.\nValue: A switch with no value.\nIf omitted: Gene rows normally disappear in transcript-only output.\nConditions: For genes with children, inspect Parent relationships and the retained gene IDs.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-genes"
          }
        },
        {
          "id": "comments",
          "label": "Preserve GFF3 comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "--keep-comments"
          },
          "doc": "Purpose: Keep input comment and sequence-region lines when supported.\nValue: A switch with no value.\nIf omitted: Write the generated GFF3 version and invocation header.\nConditions: For GFF3 input and output. Other formats have different headers.\nExample: Enable to retain the local fixture comment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-comments"
          }
        },
        {
          "id": "full_attrs",
          "label": "Keep feature attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "-F"
          },
          "doc": "Purpose: Retain non-exon GFF attributes whenever present.\nValue: A switch with no value.\nIf omitted: Use the simplified attribute set.\nConditions: Required explicitly by --keep-exon-attrs. A missing -F causes a diagnostic and an early exit with status zero.\nExample: Enable to keep Name, note and color.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "exon_attrs",
          "label": "Keep attributes on individual exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "--keep-exon-attrs"
          },
          "doc": "Purpose: Preserve per-exon and CDS attributes without reducing redundant values.\nValue: A switch with no value.\nIf omitted: Use normal attribute reduction.\nConditions: Supply -F as well.\nExample: Enable with -F to retain evidence on exon rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-exon-attrs"
          }
        },
        {
          "id": "gather_attrs",
          "label": "Move exon attributes to the parent",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "-G"
          },
          "doc": "Purpose: Gather exon attributes at transcript level for GFF3.\nValue: A switch with no value.\nIf omitted: Use the attribute placement selected by the other flags.\nConditions: This switch also enables full attribute loading internally.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "attrs",
          "label": "Select attributes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "--attrs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit emitted attributes to a list of names.\nValue: Comma-separated attribute names.\nIf omitted: Use the default attribute policy.\nConditions: Structural IDs and Parent links can remain. The tagged implementation activates the list filter only when it contains more than one name.\nExample: Name,color",
          "taffish:cli": {
            "origin": "local",
            "long": "--attrs"
          }
        },
        {
          "id": "decode",
          "label": "Decode escaped attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "-D"
          },
          "doc": "Purpose: Decode URL-encoded characters in annotation attributes.\nValue: A switch with no value.\nIf omitted: Retain the default encoding behavior.\nConditions: Use retained attributes to inspect the difference. Output formatting can escape characters again.\nExample: Enable together with -F on a percent-encoded Name.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "ignore_locus",
          "label": "Ignore input locus annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--ignore-locus"
          },
          "doc": "Purpose: Drop existing locus annotations during reading.\nValue: A switch with no value.\nIf omitted: Keep the normal interpretation of input locus features.\nConditions: This applies to input annotations. Loci produced by a new clustering pass form separate output.\nExample: Enable on locus.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-locus"
          }
        },
        {
          "id": "force_exons",
          "label": "Represent leaf features as exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--force-exons"
          },
          "doc": "Purpose: Treat the lowest-level features as exons during loading and printing.\nValue: A switch with no value.\nIf omitted: Use the source feature hierarchy.\nConditions: The printed feature set depends on the chosen format.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-exons"
          }
        },
        {
          "id": "gene_to_exon",
          "label": "Treat standalone genes as transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--gene2exon"
          },
          "doc": "Purpose: Allow an isolated gene to acquire an exon spanning its coordinates.\nValue: A switch with no value.\nIf omitted: Keep ordinary gene handling.\nConditions: Use preserved genes or -O when inspecting the resulting hierarchy.\nExample: Enable with -O on orphans.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2exon"
          }
        },
        {
          "id": "adopt",
          "label": "Assign an enclosing gene",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "--t-adopt"
          },
          "doc": "Purpose: Look for a containing or overlapping gene when a transcript has no explicit parent.\nValue: A switch with no value.\nIf omitted: Honor explicit parents without this search.\nConditions: A compatible gene must be available in the loaded annotation.\nExample: Enable with --keep-genes for orphan.",
          "taffish:cli": {
            "origin": "local",
            "long": "--t-adopt"
          }
        },
        {
          "id": "merge_close",
          "label": "Merge very close exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-Z"
          },
          "doc": "Purpose: Merge neighboring exons separated by an intron shorter than four bases.\nValue: A switch with no value.\nIf omitted: Leave normal exon boundaries intact.\nConditions: Inspect the affected transcript because exon count and intervals may change.\nExample: Enable on close.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Z"
          }
        },
        {
          "id": "ensembl",
          "label": "Read Ensembl-style annotation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-L"
          },
          "doc": "Purpose: Apply Ensembl ID and biotype processing during conversion.\nValue: A switch with no value.\nIf omitted: Retain ordinary IDs and parsing rules.\nConditions: Version attributes in GTF can become ID suffixes. A transcript still needs usable annotated features.\nExample: Enable on versioned.gtf to obtain ENST001.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "add_description",
          "label": "Request reference descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 22,
            "prefix": "-A"
          },
          "doc": "Purpose: Request description fields associated with -s.\nValue: A switch with no value.\nIf omitted: Keep the usual annotation attributes.\nConditions: The switch is parsed, but the test annotation showed no added descr attribute. Confirm the output for your record type.\nExample: Enable with sizes.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "sizes",
          "label": "Sequence metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 23,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply reference names, lengths and descriptions.\nValue: A tab-delimited text file with name, length and description columns.\nIf omitted: Load no separate metadata table.\nConditions: Names must match the relevant records. This is distinct from the reference order used by --sort-by.\nExample: sizes.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "rename",
          "label": "Reference name mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 24,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace named references when writing output.\nValue: Two whitespace-delimited columns with original and replacement names.\nIf omitted: Keep the input reference names.\nConditions: References absent from the table keep their original name. Coordinate filters see translated IDs.\nExample: map.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "sort_alpha",
          "label": "Alphabetical reference order",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 25,
            "prefix": "--sort-alpha"
          },
          "doc": "Purpose: Order output references alphabetically.\nValue: A switch with no value.\nIf omitted: Keep their encounter order by default.\nConditions: Cannot be combined with --sort-by. The input-order reader disables batch sorting.\nExample: Enable to put refA before refB.",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-alpha"
          }
        },
        {
          "id": "sort_by",
          "label": "Reference order file",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--sort-by",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Use the supplied reference list to establish sequence order.\nValue: A text file, preferably one reference name per line in the desired order.\nIf omitted: Use encounter order unless alphabetical sorting is requested.\nConditions: The native loader tokenizes whitespace, commas and semicolons. The native program rejects concurrent --sort-alpha.\nExample: order.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--sort-by"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 27,
            "prefix": "-v"
          },
          "doc": "Purpose: Report duplicate IDs, discarded records and other loader messages when applicable.\nValue: A switch with no value.\nIf omitted: Use ordinary native diagnostics.\nConditions: Native -E is equivalent. At the top level taf-gffread -v is the host version query. These forms explicitly call gffread first.\nExample: Enable to see the native command and loading diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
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
            "position": 28,
            "prefix": "--debug"
          },
          "doc": "Purpose: Pass the additional debug mode accepted by the fixed parser.\nValue: A switch with no value.\nIf omitted: Leave the debug flag unset.\nConditions: This build produced no separate data product for this switch; use -v for observable loader diagnostics.\nExample: Enable together with native verbosity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 29,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 30,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 37,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 38,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 39,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "merge",
          "label": "Collapse redundant transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-M"
          },
          "doc": "Purpose: Cluster transcripts into loci and choose representatives of redundant models.\nValue: A switch with no value.\nIf omitted: Skip collapsing. --cluster-only can group without removing models.\nConditions: Also spelled --merge. The default collapse uses matching intron chains and compatible contained boundaries.\nExample: Enable on merge.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-M",
            "long": "--merge"
          }
        },
        {
          "id": "cluster",
          "label": "Group without collapsing",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "--cluster-only"
          },
          "doc": "Purpose: Emit locus records while retaining duplicate transcripts.\nValue: A switch with no value.\nIf omitted: No locus grouping unless another grouping option applies.\nConditions: Overrides collapsing when both modes are set. -K, -Q and -Y are rejected with this mode.\nExample: Enable to retain outer and inside.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cluster-only"
          }
        },
        {
          "id": "contained",
          "label": "Collapse contained intron chains",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-K"
          },
          "doc": "Purpose: Treat a matching subset of a longer intron chain as redundant.\nValue: A switch with no value.\nIf omitted: Require a matching complete chain in normal merge mode.\nConditions: Requires -M/--merge and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-K"
          }
        },
        {
          "id": "cset",
          "label": "Collapse contained single-exon transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "--cset"
          },
          "doc": "Purpose: Treat a single exon wholly contained in a multi-exon transcript exon as redundant.\nValue: A switch with no value.\nIf omitted: Use normal single-exon comparison.\nConditions: Requires -K during merge.\nExample: Enable with -M and -K.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cset"
          }
        },
        {
          "id": "relaxed",
          "label": "Relax boundary containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-Q"
          },
          "doc": "Purpose: Compare introns without requiring the same outer boundary containment.\nValue: A switch with no value.\nIf omitted: Use normal merge containment.\nConditions: Requires -M and is rejected with --cluster-only. Single-exon comparison uses the native overlap criterion.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Q"
          }
        },
        {
          "id": "opposite_single",
          "label": "Collapse overlapping single-exon models",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-Y"
          },
          "doc": "Purpose: Broaden single-exon collapsing to overlaps on either strand.\nValue: A switch with no value.\nIf omitted: Use the standard single-exon comparison.\nConditions: Implies relaxed containment. Requires -M and is rejected with --cluster-only.\nExample: Enable during merge.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Y"
          }
        },
        {
          "id": "coverage",
          "label": "Report exonic coverage by strand",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--cov-info"
          },
          "doc": "Purpose: Report the union of covered exonic bases within the clustered loci.\nValue: A switch with no value.\nIf omitted: Skip the coverage report.\nConditions: Writes counts to stdout. The input-order streaming mode disables coverage. Use -o when also requesting named annotation records.\nExample: Enable for per-strand totals.",
          "taffish:cli": {
            "origin": "local",
            "long": "--cov-info"
          }
        },
        {
          "id": "reference",
          "label": "Genomic FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 47,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the genomic bases matched by annotation reference names.\nValue: A readable multi-FASTA, optionally with a matching adjacent .fai.\nIf omitted: No genome is opened.\nConditions: Use this or the paired-index input for sequence extraction and coding or splice checks. Without an index the native program can create one beside the FASTA or in the working directory.\nExample: reference.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "index",
          "label": "Genomic FASTA index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 48,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open an existing .fa.fai and its matching .fa file.\nValue: An index named NAME.fa.fai staged with NAME.fa.\nIf omitted: No genome is opened through an index path.\nConditions: The staged companion must contain the exact reference bytes used to build the index. For other FASTA suffixes, select the primary FASTA with its optional adjacent index.\nExample: reference.fa.fai",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.fa",
              "required": true
            }
          ]
        },
        {
          "id": "reference_dir",
          "label": "Per-reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 49,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pass the advertised directory of one FASTA per reference.\nValue: A directory containing files named for the annotation references.\nIf omitted: Do not open a reference directory.\nConditions: The tested release returned an empty span FASTA and failed spliced/CDS extraction on matching directory files. Use a multi-FASTA for sequence-dependent tasks. A table that uses only annotation coordinates succeeds.\nExample: wrapped-refs",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "valid_cds",
          "label": "Filter internal coding stops",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 50,
            "prefix": "-V"
          },
          "doc": "Purpose: Discard annotated CDS records with an in-frame stop.\nValue: A switch with no value.\nIf omitted: Skip internal-stop filtering.\nConditions: Requires a genomic reference. Noncoding transcripts can pass this test unless -C is also selected.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "complete_cds",
          "label": "Require complete annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 51,
            "prefix": "-J"
          },
          "doc": "Purpose: Check start, terminal stop and internal stops for annotated coding models.\nValue: A switch with no value.\nIf omitted: Skip completeness filtering.\nConditions: Implies -V and requires a genomic reference. This build can retain noncoding transcripts, so add -C for a coding-only report.\nExample: Enable with -C on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-J"
          }
        },
        {
          "id": "phase",
          "label": "Try other CDS phases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 52,
            "prefix": "-H"
          },
          "doc": "Purpose: Allow phase adjustment during the in-frame-stop check.\nValue: A switch with no value.\nIf omitted: Use the annotated CDS phase.\nConditions: Takes effect during -V checking or when -J invokes it.\nExample: Enable with -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "both_strands",
          "label": "Check the other strand of a single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "-B"
          },
          "doc": "Purpose: Consider the opposite strand when checking eligible single-exon coding transcripts.\nValue: A switch with no value.\nIf omitted: Use the annotated strand.\nConditions: Intended with -V and a genomic reference.\nExample: Enable with -V on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "splice",
          "label": "Filter noncanonical splice sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "-N"
          },
          "doc": "Purpose: Discard multi-exon records with a disallowed donor/acceptor pair.\nValue: A switch with no value.\nIf omitted: Do not inspect intron boundary bases.\nConditions: Requires a matching genome. Accepted pairs include GT-AG, GC-AG and AT-AC.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "cds_attrs",
          "label": "Annotate coding status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "-P"
          },
          "doc": "Purpose: Add status attributes describing coding completeness or internal stops.\nValue: A switch with no value.\nIf omitted: Do not add coding-status attributes.\nConditions: Supply reference bases when processing coding records. Inspect attributes such as partialness or InFrameStop in the output GFF3.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "adjust",
          "label": "Adjust annotated stop coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "--adj-stop"
          },
          "doc": "Purpose: Allow native stop-coordinate adjustment and coding-status annotation.\nValue: A switch with no value.\nIf omitted: Keep normal annotated stop coordinates.\nConditions: Enables -P. Supply genomic bases and inspect the reported CDS coordinates and attributes.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adj-stop"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 57,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "dup",
          "label": "Redundancy report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 58,
            "prefix": "-d",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write discarded-transcript to retained-transcript mappings.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the duplicate mapping report.\nConditions: Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: duplicates.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-d"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 59,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "spliced",
          "label": "Spliced transcript FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 60,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write exon-joined transcript sequences in transcript orientation.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip spliced FASTA.\nConditions: Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: exons.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "span",
          "label": "Genomic transcript-span FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 61,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the genomic interval spanning the transcript, including introns.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip whole-span FASTA.\nConditions: Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: span.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "cds",
          "label": "Coding FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 62,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the spliced coding bases for records with annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip CDS FASTA.\nConditions: Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: cds.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "protein",
          "label": "Translated FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 63,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the native translation of annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip protein FASTA.\nConditions: Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "padding",
          "label": "Flank bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 64,
            "prefix": "--w-add"
          },
          "doc": "Purpose: Extend a spliced transcript or whole-span sequence at both outer boundaries.\nValue: An integer number of additional bases at each end.\nIf omitted: Use no additional flanking bases.\nConditions: Requires an active -w or -u destination. Extension is limited by available reference sequence.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-add"
          }
        },
        {
          "id": "no_cds_def",
          "label": "Omit CDS span from transcript headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 65,
            "prefix": "--w-nocds"
          },
          "doc": "Purpose: Suppress the CDS annotation in -w FASTA deflines.\nValue: A switch with no value.\nIf omitted: Allow the CDS interval to appear in the transcript header.\nConditions: Applies to -w.\nExample: Enable with spliced transcript FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-nocds"
          }
        },
        {
          "id": "coordinates",
          "label": "Add exon coordinates to FASTA headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 66,
            "prefix": "-W"
          },
          "doc": "Purpose: Add exon coordinates projected onto the spliced sequence.\nValue: A switch with no value.\nIf omitted: Use shorter FASTA deflines.\nConditions: Applies to transcript, CDS and protein FASTA outputs where available.\nExample: Enable together with -w or -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-W"
          }
        },
        {
          "id": "star",
          "label": "Use an asterisk for stop codons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 67,
            "prefix": "-S"
          },
          "doc": "Purpose: Write an internal stop as * in translated FASTA.\nValue: A switch with no value.\nIf omitted: Use a dot for an internal stop.\nConditions: Applies to -y. A terminal stop can still be trimmed.\nExample: Enable for peptides.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "stream"
              }
            ]
          },
          {
            "key": "annotation-format",
            "label": "Annotation format",
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "all_records"
              },
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "sort_alpha"
              },
              {
                "input": "sort_by"
              },
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "loci",
            "label": "Loci",
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              }
            ]
          },
          {
            "key": "reference-and-coding-checks",
            "label": "Reference and coding checks",
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "reference-or-index",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "index"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "index-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "index"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "sequence-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "index"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_dir"
                  }
                }
              ]
            },
            "doc": "Select a matching reference for genomic sequence checks, annotated coding status or FASTA export.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "valid_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "complete_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "splice"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cds_attrs"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "adjust"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                }
              ]
            }
          },
          {
            "key": "one-reference-order",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "sort_by"
                    }
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "sort_alpha"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "An explicit order and alphabetical order cannot be requested together.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "all-features-format",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "any",
                "args": [
                  {
                    "op": "eq",
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "bed"
                    },
                    "value": true
                  },
                  {
                    "op": "eq",
                    "ref": {
                      "input": "tlf"
                    },
                    "value": true
                  }
                ]
              }
            },
            "doc": "The native all-records mode rejects GTF, BED or TLF output.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "all_records"
              },
              "value": true
            }
          },
          {
            "key": "exon-attributes",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "full_attrs"
              },
              "value": true
            },
            "doc": "The native loader requires explicit -F to preserve per-exon attributes.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "exon_attrs"
              },
              "value": true
            }
          },
          {
            "key": "collapse-required",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "merge"
              },
              "value": true
            },
            "doc": "The collapse refinements require -M or --merge.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "collapse-not-cluster-only",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "eq",
                "ref": {
                  "input": "cluster"
                },
                "value": true
              }
            },
            "doc": "The three collapse refinements are rejected with --cluster-only.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "contained"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "relaxed"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "opposite_single"
                  },
                  "value": true
                }
              ]
            }
          },
          {
            "key": "contained-single",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "contained"
              },
              "value": true
            },
            "doc": "--cset requires the -K contained-chain option.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "cset"
              },
              "value": true
            }
          },
          {
            "key": "padding-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                }
              ]
            },
            "doc": "Flanking bases require a spliced or genomic-span FASTA destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "padding"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "annotation",
            "label": "Read an annotation stream",
            "doc": "Redirect a finite GFF3 input and collect the selected annotation result.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "stream"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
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
                "doc": "Read GFF3 from a finite byte stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.gff3"
                    }
                  }
                ]
              },
              {
                "key": "stdin-format-gtf",
                "doc": "Read GFF3 and output GTF.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-annotation",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "bed",
            "label": "Read BED from stdin",
            "doc": "Use an explicit format for streamed BED.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "in_bed"
              },
              {
                "input": "table"
              },
              {
                "input": "stream"
              },
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "in_bed"
              },
              {
                "input": "table"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read the two exon blocks into a table.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.bed"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_bed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "table"
                    },
                    "value": "@id,@exons"
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.bed"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-bed",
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
                      "op": "eq",
                      "ref": {
                        "input": "in_bed"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "tlf",
            "label": "Read TLF from stdin",
            "doc": "Use an explicit format for streamed TLF.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "in_tlf"
              },
              {
                "input": "bed"
              },
              {
                "input": "stream"
              },
              {
                "input": "gtf"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              }
            ],
            "common": [
              {
                "input": "in_tlf"
              },
              {
                "input": "bed"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read transcript-line input and write BED.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.tlf"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "in_tlf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "bed"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.tlf"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-tlf",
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
                      "op": "eq",
                      "ref": {
                        "input": "in_tlf"
                      },
                      "value": true
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "junctions",
            "label": "Extract streamed junctions",
            "doc": "Report one intronic interval per junction.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "junctions"
              },
              {
                "input": "stream"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "junctions"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Read a finite GFF3 and write junctions to stdout.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "junctions"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-junctions",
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
                        "input": "junctions"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "loci",
            "label": "Merge streamed annotations",
            "doc": "Read the complete input, then group and collapse models.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "merge"
              },
              {
                "input": "dup"
              },
              {
                "input": "stream"
              },
              {
                "input": "cluster"
              },
              {
                "input": "contained"
              },
              {
                "input": "cset"
              },
              {
                "input": "relaxed"
              },
              {
                "input": "opposite_single"
              },
              {
                "input": "coverage"
              },
              {
                "input": "out"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "merge"
              },
              {
                "input": "dup"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Return the duplicate mapping from a streamed annotation.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "merge.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "merge"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "dup"
                    },
                    "value": "duplicates.tsv"
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "merge.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-loci",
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
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "fasta",
            "label": "Extract from streamed annotation",
            "doc": "Use a named reference with a finite annotation stream.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "spliced"
              },
              {
                "input": "stream"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "dup"
              },
              {
                "input": "junctions"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "reference"
              },
              {
                "input": "spliced"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write exon-joined sequences from the streamed records.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "ann.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "reference"
                    },
                    "value": {
                      "class": "File",
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "-"
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "ann.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-fasta",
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
                        "input": "spliced"
                      }
                    }
                  ]
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-dup",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-dup",
            "label": "Redundancy report",
            "doc": "Write discarded-transcript to retained-transcript mappings. Use during -M collapse. Without collapse the file can be empty; stdout can also be selected explicitly. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "dup"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "dup"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "dup"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          },
          {
            "key": "named-spliced",
            "label": "Spliced transcript FASTA",
            "doc": "Write exon-joined transcript sequences in transcript orientation. Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "spliced"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "spliced"
            }
          },
          {
            "key": "named-span",
            "label": "Genomic transcript-span FASTA",
            "doc": "Write the genomic interval spanning the transcript, including introns. Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "span"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "span"
            }
          },
          {
            "key": "named-cds",
            "label": "Coding FASTA",
            "doc": "Write the spliced coding bases for records with annotated CDS. Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "cds"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "cds"
            }
          },
          {
            "key": "named-protein",
            "label": "Translated FASTA",
            "doc": "Write the native translation of annotated CDS. Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "protein"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "protein"
            }
          },
          {
            "key": "reference-index",
            "label": "Optional generated FASTA index",
            "doc": "Without an adjacent index the native reader can write a .fai in the working directory. Compare it with the FASTA used for that job.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "output": "products"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
      "id": "#in-order",
      "class": "CommandLineTool",
      "label": "Process one grouped annotation in input order",
      "doc": "GffRead --stream reads one grouped annotation in arrival order. It bypasses batch sorting, merging and coverage.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "--stream"
      ],
      "inputs": [
        {
          "id": "sources",
          "label": "Named annotations",
          "type": {
            "type": "array",
            "items": "File"
          },
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 100,
            "valueFrom": "$(tf_paths_v1(self))"
          },
          "doc": "Purpose: Read the selected annotation files in the listed order.\nValue: A list of GFF3, GTF, BED or TLF Files.\nIf omitted: At least one named input is required.\nConditions: For one-pass reading choose exactly one file with exons grouped by transcript. Use the separate stdin form for a stream.\nExample: ann.gff3"
        },
        {
          "id": "gtf",
          "label": "GTF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-T"
          },
          "doc": "Purpose: Write transcript features in GTF.\nValue: A switch with no value.\nIf omitted: Write simplified GFF3 by default.\nConditions: The same format is available as --gtf. The all-records -O mode rejects GTF.\nExample: Enable to obtain converted.gtf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--gtf"
          }
        },
        {
          "id": "bed",
          "label": "BED output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--bed"
          },
          "doc": "Purpose: Write transcript intervals as BED with exon blocks.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: BED uses zero-based starts and an exclusive end. On readback by this release, a transcript without CDS can acquire a CDS covering its exons. GTF and TLF preserved the tested coding states. -O rejects BED.\nExample: Enable to read blocks for tx1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        },
        {
          "id": "tlf",
          "label": "One line per transcript",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--tlf"
          },
          "doc": "Purpose: Write exon spans and CDS coordinates in a transcript-line-format record.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: This format uses semicolon-separated GFF attributes. -O cannot be used with TLF.\nExample: Enable for one line per transcript.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tlf"
          }
        },
        {
          "id": "table",
          "label": "Tabular report columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one field per requested attribute in a tab-separated report.\nValue: A comma-delimited list of attribute names or @ fields such as @id, @chr, @exons, @introns, @covlen and @cdslen.\nIf omitted: Write the selected annotation format.\nConditions: The native table has no header. Missing values can be dots. With FASTA outputs, selected fields other than @id can also appear in deflines.\nExample: @id,@chr,@numexons",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "in_bed",
          "label": "Interpret input as BED",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--in-bed"
          },
          "doc": "Purpose: Parse records as BED even when the name has a different suffix.\nValue: A switch with no value.\nIf omitted: A .bed suffix can select this reader automatically.\nConditions: Supply BED12 blocks to represent multiple exons. A BED written from noncoding transcripts by this release can be read back as coding. Explicit format selection also works on stdin.\nExample: Enable for bed-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-bed"
          }
        },
        {
          "id": "in_tlf",
          "label": "Interpret input as TLF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--in-tlf"
          },
          "doc": "Purpose: Read exons and CDS from transcript-line attributes.\nValue: A switch with no value.\nIf omitted: A .tlf suffix can select this reader automatically.\nConditions: Use this option for a finite TLF stream or a differently named input file.\nExample: Enable for flat-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-tlf"
          }
        },
        {
          "id": "keep_genes",
          "label": "Preserve gene records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--keep-genes"
          },
          "doc": "Purpose: Keep gene features in normal transcript-only processing.\nValue: A switch with no value.\nIf omitted: Gene rows normally disappear in transcript-only output.\nConditions: For genes with children, inspect Parent relationships and the retained gene IDs.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-genes"
          }
        },
        {
          "id": "comments",
          "label": "Preserve GFF3 comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--keep-comments"
          },
          "doc": "Purpose: Keep input comment and sequence-region lines when supported.\nValue: A switch with no value.\nIf omitted: Write the generated GFF3 version and invocation header.\nConditions: For GFF3 input and output. Other formats have different headers.\nExample: Enable to retain the local fixture comment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-comments"
          }
        },
        {
          "id": "full_attrs",
          "label": "Keep feature attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-F"
          },
          "doc": "Purpose: Retain non-exon GFF attributes whenever present.\nValue: A switch with no value.\nIf omitted: Use the simplified attribute set.\nConditions: Required explicitly by --keep-exon-attrs. A missing -F causes a diagnostic and an early exit with status zero.\nExample: Enable to keep Name, note and color.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "exon_attrs",
          "label": "Keep attributes on individual exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--keep-exon-attrs"
          },
          "doc": "Purpose: Preserve per-exon and CDS attributes without reducing redundant values.\nValue: A switch with no value.\nIf omitted: Use normal attribute reduction.\nConditions: Supply -F as well.\nExample: Enable with -F to retain evidence on exon rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-exon-attrs"
          }
        },
        {
          "id": "gather_attrs",
          "label": "Move exon attributes to the parent",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-G"
          },
          "doc": "Purpose: Gather exon attributes at transcript level for GFF3.\nValue: A switch with no value.\nIf omitted: Use the attribute placement selected by the other flags.\nConditions: This switch also enables full attribute loading internally.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "attrs",
          "label": "Select attributes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--attrs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit emitted attributes to a list of names.\nValue: Comma-separated attribute names.\nIf omitted: Use the default attribute policy.\nConditions: Structural IDs and Parent links can remain. The tagged implementation activates the list filter only when it contains more than one name.\nExample: Name,color",
          "taffish:cli": {
            "origin": "local",
            "long": "--attrs"
          }
        },
        {
          "id": "decode",
          "label": "Decode escaped attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-D"
          },
          "doc": "Purpose: Decode URL-encoded characters in annotation attributes.\nValue: A switch with no value.\nIf omitted: Retain the default encoding behavior.\nConditions: Use retained attributes to inspect the difference. Output formatting can escape characters again.\nExample: Enable together with -F on a percent-encoded Name.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "ignore_locus",
          "label": "Ignore input locus annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--ignore-locus"
          },
          "doc": "Purpose: Drop existing locus annotations during reading.\nValue: A switch with no value.\nIf omitted: Keep the normal interpretation of input locus features.\nConditions: This applies to input annotations. Loci produced by a new clustering pass form separate output.\nExample: Enable on locus.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-locus"
          }
        },
        {
          "id": "force_exons",
          "label": "Represent leaf features as exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--force-exons"
          },
          "doc": "Purpose: Treat the lowest-level features as exons during loading and printing.\nValue: A switch with no value.\nIf omitted: Use the source feature hierarchy.\nConditions: The printed feature set depends on the chosen format.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-exons"
          }
        },
        {
          "id": "gene_to_exon",
          "label": "Treat standalone genes as transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--gene2exon"
          },
          "doc": "Purpose: Allow an isolated gene to acquire an exon spanning its coordinates.\nValue: A switch with no value.\nIf omitted: Keep ordinary gene handling.\nConditions: Use preserved genes or -O when inspecting the resulting hierarchy.\nExample: Enable with -O on orphans.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2exon"
          }
        },
        {
          "id": "adopt",
          "label": "Assign an enclosing gene",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--t-adopt"
          },
          "doc": "Purpose: Look for a containing or overlapping gene when a transcript has no explicit parent.\nValue: A switch with no value.\nIf omitted: Honor explicit parents without this search.\nConditions: A compatible gene must be available in the loaded annotation.\nExample: Enable with --keep-genes for orphan.",
          "taffish:cli": {
            "origin": "local",
            "long": "--t-adopt"
          }
        },
        {
          "id": "merge_close",
          "label": "Merge very close exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-Z"
          },
          "doc": "Purpose: Merge neighboring exons separated by an intron shorter than four bases.\nValue: A switch with no value.\nIf omitted: Leave normal exon boundaries intact.\nConditions: Inspect the affected transcript because exon count and intervals may change.\nExample: Enable on close.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Z"
          }
        },
        {
          "id": "ensembl",
          "label": "Read Ensembl-style annotation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-L"
          },
          "doc": "Purpose: Apply Ensembl ID and biotype processing during conversion.\nValue: A switch with no value.\nIf omitted: Retain ordinary IDs and parsing rules.\nConditions: Version attributes in GTF can become ID suffixes. A transcript still needs usable annotated features.\nExample: Enable on versioned.gtf to obtain ENST001.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "add_description",
          "label": "Request reference descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-A"
          },
          "doc": "Purpose: Request description fields associated with -s.\nValue: A switch with no value.\nIf omitted: Keep the usual annotation attributes.\nConditions: The switch is parsed, but the test annotation showed no added descr attribute. Confirm the output for your record type.\nExample: Enable with sizes.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "sizes",
          "label": "Sequence metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply reference names, lengths and descriptions.\nValue: A tab-delimited text file with name, length and description columns.\nIf omitted: Load no separate metadata table.\nConditions: Names must match the relevant records. This is distinct from the reference order used by --sort-by.\nExample: sizes.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "rename",
          "label": "Reference name mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 23,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace named references when writing output.\nValue: Two whitespace-delimited columns with original and replacement names.\nIf omitted: Keep the input reference names.\nConditions: References absent from the table keep their original name. Coordinate filters see translated IDs.\nExample: map.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-v"
          },
          "doc": "Purpose: Report duplicate IDs, discarded records and other loader messages when applicable.\nValue: A switch with no value.\nIf omitted: Use ordinary native diagnostics.\nConditions: Native -E is equivalent. At the top level taf-gffread -v is the host version query. These forms explicitly call gffread first.\nExample: Enable to see the native command and loading diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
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
            "position": 25,
            "prefix": "--debug"
          },
          "doc": "Purpose: Pass the additional debug mode accepted by the fixed parser.\nValue: A switch with no value.\nIf omitted: Leave the debug flag unset.\nConditions: This build produced no separate data product for this switch; use -v for observable loader diagnostics.\nExample: Enable together with native verbosity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "reference",
          "label": "Genomic FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 37,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the genomic bases matched by annotation reference names.\nValue: A readable multi-FASTA, optionally with a matching adjacent .fai.\nIf omitted: No genome is opened.\nConditions: Use this or the paired-index input for sequence extraction and coding or splice checks. Without an index the native program can create one beside the FASTA or in the working directory.\nExample: reference.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "index",
          "label": "Genomic FASTA index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open an existing .fa.fai and its matching .fa file.\nValue: An index named NAME.fa.fai staged with NAME.fa.\nIf omitted: No genome is opened through an index path.\nConditions: The staged companion must contain the exact reference bytes used to build the index. For other FASTA suffixes, select the primary FASTA with its optional adjacent index.\nExample: reference.fa.fai",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.fa",
              "required": true
            }
          ]
        },
        {
          "id": "reference_dir",
          "label": "Per-reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pass the advertised directory of one FASTA per reference.\nValue: A directory containing files named for the annotation references.\nIf omitted: Do not open a reference directory.\nConditions: The tested release returned an empty span FASTA and failed spliced/CDS extraction on matching directory files. Use a multi-FASTA for sequence-dependent tasks. A table that uses only annotation coordinates succeeds.\nExample: wrapped-refs",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "valid_cds",
          "label": "Filter internal coding stops",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-V"
          },
          "doc": "Purpose: Discard annotated CDS records with an in-frame stop.\nValue: A switch with no value.\nIf omitted: Skip internal-stop filtering.\nConditions: Requires a genomic reference. Noncoding transcripts can pass this test unless -C is also selected.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "complete_cds",
          "label": "Require complete annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-J"
          },
          "doc": "Purpose: Check start, terminal stop and internal stops for annotated coding models.\nValue: A switch with no value.\nIf omitted: Skip completeness filtering.\nConditions: Implies -V and requires a genomic reference. This build can retain noncoding transcripts, so add -C for a coding-only report.\nExample: Enable with -C on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-J"
          }
        },
        {
          "id": "phase",
          "label": "Try other CDS phases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-H"
          },
          "doc": "Purpose: Allow phase adjustment during the in-frame-stop check.\nValue: A switch with no value.\nIf omitted: Use the annotated CDS phase.\nConditions: Takes effect during -V checking or when -J invokes it.\nExample: Enable with -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "both_strands",
          "label": "Check the other strand of a single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "-B"
          },
          "doc": "Purpose: Consider the opposite strand when checking eligible single-exon coding transcripts.\nValue: A switch with no value.\nIf omitted: Use the annotated strand.\nConditions: Intended with -V and a genomic reference.\nExample: Enable with -V on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "splice",
          "label": "Filter noncanonical splice sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-N"
          },
          "doc": "Purpose: Discard multi-exon records with a disallowed donor/acceptor pair.\nValue: A switch with no value.\nIf omitted: Do not inspect intron boundary bases.\nConditions: Requires a matching genome. Accepted pairs include GT-AG, GC-AG and AT-AC.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "cds_attrs",
          "label": "Annotate coding status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-P"
          },
          "doc": "Purpose: Add status attributes describing coding completeness or internal stops.\nValue: A switch with no value.\nIf omitted: Do not add coding-status attributes.\nConditions: Supply reference bases when processing coding records. Inspect attributes such as partialness or InFrameStop in the output GFF3.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "adjust",
          "label": "Adjust annotated stop coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--adj-stop"
          },
          "doc": "Purpose: Allow native stop-coordinate adjustment and coding-status annotation.\nValue: A switch with no value.\nIf omitted: Keep normal annotated stop coordinates.\nConditions: Enables -P. Supply genomic bases and inspect the reported CDS coordinates and attributes.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adj-stop"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 47,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 48,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "spliced",
          "label": "Spliced transcript FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 49,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write exon-joined transcript sequences in transcript orientation.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip spliced FASTA.\nConditions: Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: exons.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "span",
          "label": "Genomic transcript-span FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 50,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the genomic interval spanning the transcript, including introns.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip whole-span FASTA.\nConditions: Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: span.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "cds",
          "label": "Coding FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 51,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the spliced coding bases for records with annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip CDS FASTA.\nConditions: Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: cds.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "protein",
          "label": "Translated FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the native translation of annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip protein FASTA.\nConditions: Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "padding",
          "label": "Flank bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--w-add"
          },
          "doc": "Purpose: Extend a spliced transcript or whole-span sequence at both outer boundaries.\nValue: An integer number of additional bases at each end.\nIf omitted: Use no additional flanking bases.\nConditions: Requires an active -w or -u destination. Extension is limited by available reference sequence.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-add"
          }
        },
        {
          "id": "no_cds_def",
          "label": "Omit CDS span from transcript headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--w-nocds"
          },
          "doc": "Purpose: Suppress the CDS annotation in -w FASTA deflines.\nValue: A switch with no value.\nIf omitted: Allow the CDS interval to appear in the transcript header.\nConditions: Applies to -w.\nExample: Enable with spliced transcript FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-nocds"
          }
        },
        {
          "id": "coordinates",
          "label": "Add exon coordinates to FASTA headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "-W"
          },
          "doc": "Purpose: Add exon coordinates projected onto the spliced sequence.\nValue: A switch with no value.\nIf omitted: Use shorter FASTA deflines.\nConditions: Applies to transcript, CDS and protein FASTA outputs where available.\nExample: Enable together with -w or -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-W"
          }
        },
        {
          "id": "star",
          "label": "Use an asterisk for stop codons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "-S"
          },
          "doc": "Purpose: Write an internal stop as * in translated FASTA.\nValue: A switch with no value.\nIf omitted: Use a dot for an internal stop.\nConditions: Applies to -y. A terminal stop can still be trimmed.\nExample: Enable for peptides.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "unknown",
          "doc": "Leave stdin unused for a named-file task or a query."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "sources"
              }
            ]
          },
          {
            "key": "annotation-format",
            "label": "Annotation format",
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "reference-and-coding-checks",
            "label": "Reference and coding checks",
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "annotation-count",
            "severity": "error",
            "assert": {
              "op": "count",
              "ref": {
                "input": "sources"
              },
              "min": 1,
              "max": 1
            },
            "doc": "Select exactly one grouped input for one-pass reading.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-index",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "index"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "index-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "index"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "sequence-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "index"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_dir"
                  }
                }
              ]
            },
            "doc": "Select a matching reference for genomic sequence checks, annotated coding status or FASTA export.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "valid_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "complete_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "splice"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cds_attrs"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "adjust"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                }
              ]
            }
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "exon-attributes",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "full_attrs"
              },
              "value": true
            },
            "doc": "The native loader requires explicit -F to preserve per-exon attributes.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "exon_attrs"
              },
              "value": true
            }
          },
          {
            "key": "padding-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                }
              ]
            },
            "doc": "Flanking bases require a spliced or genomic-span FASTA destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "padding"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "one-pass",
            "label": "Process grouped input in its original order",
            "doc": "Supply a single annotation with each transcript grouped with its exons. The one-pass parser bypasses normal batch grouping and sorting.",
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
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              },
              {
                "input": "out"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ],
            "common": [
              {
                "input": "sources"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Inspect the grouped annotation in input order.",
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
                        "location": "single.gff3"
                      }
                    ]
                  }
                ]
              },
              {
                "key": "stream-seq",
                "doc": "Read the grouped annotation and write spliced FASTA.",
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
                      "location": "reference.fa"
                    }
                  },
                  {
                    "ref": {
                      "input": "spliced"
                    },
                    "value": "exons.fa"
                  },
                  {
                    "ref": {
                      "input": "sources"
                    },
                    "value": [
                      {
                        "class": "File",
                        "location": "single.gff3"
                      }
                    ]
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-one-pass",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "sources"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          },
          {
            "key": "named-spliced",
            "label": "Spliced transcript FASTA",
            "doc": "Write exon-joined transcript sequences in transcript orientation. Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "spliced"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "spliced"
            }
          },
          {
            "key": "named-span",
            "label": "Genomic transcript-span FASTA",
            "doc": "Write the genomic interval spanning the transcript, including introns. Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "span"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "span"
            }
          },
          {
            "key": "named-cds",
            "label": "Coding FASTA",
            "doc": "Write the spliced coding bases for records with annotated CDS. Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "cds"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "cds"
            }
          },
          {
            "key": "named-protein",
            "label": "Translated FASTA",
            "doc": "Write the native translation of annotated CDS. Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "protein"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "protein"
            }
          },
          {
            "key": "reference-index",
            "label": "Optional generated FASTA index",
            "doc": "Without an adjacent index the native reader can write a .fai in the working directory. Compare it with the FASTA used for that job.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "output": "products"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
      "id": "#in-order-stdin",
      "class": "CommandLineTool",
      "label": "Process grouped stdin in input order",
      "doc": "Redirect grouped records while enabling GffRead's one-pass reader.",
      "baseCommand": [
        "taf-gffread",
        "gffread",
        "--stream",
        "-"
      ],
      "inputs": [
        {
          "id": "stream",
          "label": "Finite annotation stream",
          "type": "File",
          "taffish:inputRole": "input-path-or-stdin",
          "doc": "Purpose: Send the complete staged annotation to standard input.\nValue: One GFF3/GTF, BED or TLF input file.\nIf omitted: This task requires a finite stream.\nConditions: Select --in-bed or --in-tlf for those formats without a named suffix. --stream separately changes record processing order.\nExample: ann.gff3"
        },
        {
          "id": "gtf",
          "label": "GTF output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 1,
            "prefix": "-T"
          },
          "doc": "Purpose: Write transcript features in GTF.\nValue: A switch with no value.\nIf omitted: Write simplified GFF3 by default.\nConditions: The same format is available as --gtf. The all-records -O mode rejects GTF.\nExample: Enable to obtain converted.gtf.",
          "taffish:cli": {
            "origin": "local",
            "short": "-T",
            "long": "--gtf"
          }
        },
        {
          "id": "bed",
          "label": "BED output",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 2,
            "prefix": "--bed"
          },
          "doc": "Purpose: Write transcript intervals as BED with exon blocks.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: BED uses zero-based starts and an exclusive end. On readback by this release, a transcript without CDS can acquire a CDS covering its exons. GTF and TLF preserved the tested coding states. -O rejects BED.\nExample: Enable to read blocks for tx1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--bed"
          }
        },
        {
          "id": "tlf",
          "label": "One line per transcript",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 3,
            "prefix": "--tlf"
          },
          "doc": "Purpose: Write exon spans and CDS coordinates in a transcript-line-format record.\nValue: A switch with no value.\nIf omitted: Use the selected annotation format or default GFF3.\nConditions: This format uses semicolon-separated GFF attributes. -O cannot be used with TLF.\nExample: Enable for one line per transcript.",
          "taffish:cli": {
            "origin": "local",
            "long": "--tlf"
          }
        },
        {
          "id": "table",
          "label": "Tabular report columns",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 4,
            "prefix": "--table",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write one field per requested attribute in a tab-separated report.\nValue: A comma-delimited list of attribute names or @ fields such as @id, @chr, @exons, @introns, @covlen and @cdslen.\nIf omitted: Write the selected annotation format.\nConditions: The native table has no header. Missing values can be dots. With FASTA outputs, selected fields other than @id can also appear in deflines.\nExample: @id,@chr,@numexons",
          "taffish:cli": {
            "origin": "local",
            "long": "--table"
          }
        },
        {
          "id": "in_bed",
          "label": "Interpret input as BED",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 5,
            "prefix": "--in-bed"
          },
          "doc": "Purpose: Parse records as BED even when the name has a different suffix.\nValue: A switch with no value.\nIf omitted: A .bed suffix can select this reader automatically.\nConditions: Supply BED12 blocks to represent multiple exons. A BED written from noncoding transcripts by this release can be read back as coding. Explicit format selection also works on stdin.\nExample: Enable for bed-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-bed"
          }
        },
        {
          "id": "in_tlf",
          "label": "Interpret input as TLF",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 6,
            "prefix": "--in-tlf"
          },
          "doc": "Purpose: Read exons and CDS from transcript-line attributes.\nValue: A switch with no value.\nIf omitted: A .tlf suffix can select this reader automatically.\nConditions: Use this option for a finite TLF stream or a differently named input file.\nExample: Enable for flat-as-text.txt.",
          "taffish:cli": {
            "origin": "local",
            "long": "--in-tlf"
          }
        },
        {
          "id": "keep_genes",
          "label": "Preserve gene records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 7,
            "prefix": "--keep-genes"
          },
          "doc": "Purpose: Keep gene features in normal transcript-only processing.\nValue: A switch with no value.\nIf omitted: Gene rows normally disappear in transcript-only output.\nConditions: For genes with children, inspect Parent relationships and the retained gene IDs.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-genes"
          }
        },
        {
          "id": "comments",
          "label": "Preserve GFF3 comments",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 8,
            "prefix": "--keep-comments"
          },
          "doc": "Purpose: Keep input comment and sequence-region lines when supported.\nValue: A switch with no value.\nIf omitted: Write the generated GFF3 version and invocation header.\nConditions: For GFF3 input and output. Other formats have different headers.\nExample: Enable to retain the local fixture comment.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-comments"
          }
        },
        {
          "id": "full_attrs",
          "label": "Keep feature attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 9,
            "prefix": "-F"
          },
          "doc": "Purpose: Retain non-exon GFF attributes whenever present.\nValue: A switch with no value.\nIf omitted: Use the simplified attribute set.\nConditions: Required explicitly by --keep-exon-attrs. A missing -F causes a diagnostic and an early exit with status zero.\nExample: Enable to keep Name, note and color.",
          "taffish:cli": {
            "origin": "local",
            "short": "-F"
          }
        },
        {
          "id": "exon_attrs",
          "label": "Keep attributes on individual exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 10,
            "prefix": "--keep-exon-attrs"
          },
          "doc": "Purpose: Preserve per-exon and CDS attributes without reducing redundant values.\nValue: A switch with no value.\nIf omitted: Use normal attribute reduction.\nConditions: Supply -F as well.\nExample: Enable with -F to retain evidence on exon rows.",
          "taffish:cli": {
            "origin": "local",
            "long": "--keep-exon-attrs"
          }
        },
        {
          "id": "gather_attrs",
          "label": "Move exon attributes to the parent",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 11,
            "prefix": "-G"
          },
          "doc": "Purpose: Gather exon attributes at transcript level for GFF3.\nValue: A switch with no value.\nIf omitted: Use the attribute placement selected by the other flags.\nConditions: This switch also enables full attribute loading internally.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-G"
          }
        },
        {
          "id": "attrs",
          "label": "Select attributes",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 12,
            "prefix": "--attrs",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Limit emitted attributes to a list of names.\nValue: Comma-separated attribute names.\nIf omitted: Use the default attribute policy.\nConditions: Structural IDs and Parent links can remain. The tagged implementation activates the list filter only when it contains more than one name.\nExample: Name,color",
          "taffish:cli": {
            "origin": "local",
            "long": "--attrs"
          }
        },
        {
          "id": "decode",
          "label": "Decode escaped attributes",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 13,
            "prefix": "-D"
          },
          "doc": "Purpose: Decode URL-encoded characters in annotation attributes.\nValue: A switch with no value.\nIf omitted: Retain the default encoding behavior.\nConditions: Use retained attributes to inspect the difference. Output formatting can escape characters again.\nExample: Enable together with -F on a percent-encoded Name.",
          "taffish:cli": {
            "origin": "local",
            "short": "-D"
          }
        },
        {
          "id": "ignore_locus",
          "label": "Ignore input locus annotations",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 14,
            "prefix": "--ignore-locus"
          },
          "doc": "Purpose: Drop existing locus annotations during reading.\nValue: A switch with no value.\nIf omitted: Keep the normal interpretation of input locus features.\nConditions: This applies to input annotations. Loci produced by a new clustering pass form separate output.\nExample: Enable on locus.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--ignore-locus"
          }
        },
        {
          "id": "force_exons",
          "label": "Represent leaf features as exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 15,
            "prefix": "--force-exons"
          },
          "doc": "Purpose: Treat the lowest-level features as exons during loading and printing.\nValue: A switch with no value.\nIf omitted: Use the source feature hierarchy.\nConditions: The printed feature set depends on the chosen format.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--force-exons"
          }
        },
        {
          "id": "gene_to_exon",
          "label": "Treat standalone genes as transcripts",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 16,
            "prefix": "--gene2exon"
          },
          "doc": "Purpose: Allow an isolated gene to acquire an exon spanning its coordinates.\nValue: A switch with no value.\nIf omitted: Keep ordinary gene handling.\nConditions: Use preserved genes or -O when inspecting the resulting hierarchy.\nExample: Enable with -O on orphans.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--gene2exon"
          }
        },
        {
          "id": "adopt",
          "label": "Assign an enclosing gene",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 17,
            "prefix": "--t-adopt"
          },
          "doc": "Purpose: Look for a containing or overlapping gene when a transcript has no explicit parent.\nValue: A switch with no value.\nIf omitted: Honor explicit parents without this search.\nConditions: A compatible gene must be available in the loaded annotation.\nExample: Enable with --keep-genes for orphan.",
          "taffish:cli": {
            "origin": "local",
            "long": "--t-adopt"
          }
        },
        {
          "id": "merge_close",
          "label": "Merge very close exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 18,
            "prefix": "-Z"
          },
          "doc": "Purpose: Merge neighboring exons separated by an intron shorter than four bases.\nValue: A switch with no value.\nIf omitted: Leave normal exon boundaries intact.\nConditions: Inspect the affected transcript because exon count and intervals may change.\nExample: Enable on close.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-Z"
          }
        },
        {
          "id": "ensembl",
          "label": "Read Ensembl-style annotation",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 19,
            "prefix": "-L"
          },
          "doc": "Purpose: Apply Ensembl ID and biotype processing during conversion.\nValue: A switch with no value.\nIf omitted: Retain ordinary IDs and parsing rules.\nConditions: Version attributes in GTF can become ID suffixes. A transcript still needs usable annotated features.\nExample: Enable on versioned.gtf to obtain ENST001.2.",
          "taffish:cli": {
            "origin": "local",
            "short": "-L"
          }
        },
        {
          "id": "track",
          "label": "Output track label",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 20,
            "prefix": "-t",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Set the source column on annotation records.\nValue: One text value for GFF/GTF column two.\nIf omitted: Keep the source from input when applicable.\nConditions: This changes the reported source label and does not change placement.\nExample: toy_track",
          "taffish:cli": {
            "origin": "local",
            "short": "-t"
          }
        },
        {
          "id": "add_description",
          "label": "Request reference descriptions",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 21,
            "prefix": "-A"
          },
          "doc": "Purpose: Request description fields associated with -s.\nValue: A switch with no value.\nIf omitted: Keep the usual annotation attributes.\nConditions: The switch is parsed, but the test annotation showed no added descr attribute. Confirm the output for your record type.\nExample: Enable with sizes.tsv.",
          "taffish:cli": {
            "origin": "local",
            "short": "-A"
          }
        },
        {
          "id": "sizes",
          "label": "Sequence metadata",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 22,
            "prefix": "-s",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply reference names, lengths and descriptions.\nValue: A tab-delimited text file with name, length and description columns.\nIf omitted: Load no separate metadata table.\nConditions: Names must match the relevant records. This is distinct from the reference order used by --sort-by.\nExample: sizes.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-s"
          }
        },
        {
          "id": "rename",
          "label": "Reference name mapping",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 23,
            "prefix": "-m",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Replace named references when writing output.\nValue: Two whitespace-delimited columns with original and replacement names.\nIf omitted: Keep the input reference names.\nConditions: References absent from the table keep their original name. Coordinate filters see translated IDs.\nExample: map.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-m"
          }
        },
        {
          "id": "verbose",
          "label": "Verbose native diagnostics",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 24,
            "prefix": "-v"
          },
          "doc": "Purpose: Report duplicate IDs, discarded records and other loader messages when applicable.\nValue: A switch with no value.\nIf omitted: Use ordinary native diagnostics.\nConditions: Native -E is equivalent. At the top level taf-gffread -v is the host version query. These forms explicitly call gffread first.\nExample: Enable to see the native command and loading diagnostics.",
          "taffish:cli": {
            "origin": "local",
            "short": "-v"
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
            "position": 25,
            "prefix": "--debug"
          },
          "doc": "Purpose: Pass the additional debug mode accepted by the fixed parser.\nValue: A switch with no value.\nIf omitted: Leave the debug flag unset.\nConditions: This build produced no separate data product for this switch; use -v for observable loader diagnostics.\nExample: Enable together with native verbosity.",
          "taffish:cli": {
            "origin": "local",
            "long": "--debug"
          }
        },
        {
          "id": "ids",
          "label": "IDs to retain",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 26,
            "prefix": "--ids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Keep matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Keep all eligible IDs.\nConditions: An empty list disables ID filtering with a warning. If both include and exclude files are given, this release uses the include list.\nExample: ids.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--ids"
          }
        },
        {
          "id": "nids",
          "label": "IDs to exclude",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 27,
            "prefix": "--nids",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Discard matching feature or transcript IDs.\nValue: A text file of exact IDs.\nIf omitted: Exclude no IDs by file.\nConditions: An include list takes precedence when both are supplied.\nExample: exclude.txt",
          "taffish:cli": {
            "origin": "local",
            "long": "--nids"
          }
        },
        {
          "id": "max_intron",
          "label": "Maximum intron length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 28,
            "prefix": "-i"
          },
          "doc": "Purpose: Discard transcripts whose intron is longer than the limit.\nValue: An integer maximum in bases.\nIf omitted: The source initializes the limit to 999000000.\nConditions: Measure an intron from the end of one exon to the start of the next, excluding exon bases.\nExample: 9",
          "taffish:cli": {
            "origin": "local",
            "short": "-i"
          }
        },
        {
          "id": "min_length",
          "label": "Minimum spliced length",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 29,
            "prefix": "-l"
          },
          "doc": "Purpose: Require a minimum covered transcript length.\nValue: An integer number of exonic bases.\nIf omitted: The native minimum is zero.\nConditions: The test is against covered length, not the genomic span including introns.\nExample: 15",
          "taffish:cli": {
            "origin": "local",
            "short": "-l"
          }
        },
        {
          "id": "region",
          "label": "Reference interval",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 30,
            "prefix": "-r",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Filter by reference, strand and overlapping coordinates.\nValue: A reference name with optional leading strand and one-based inclusive coordinates.\nIf omitted: Apply no region restriction.\nConditions: Use -R to require the entire transcript. A region can have zero matching records and exit successfully.\nExample: refB:15-30",
          "taffish:cli": {
            "origin": "local",
            "short": "-r"
          }
        },
        {
          "id": "within",
          "label": "Require full containment",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 31,
            "prefix": "-R"
          },
          "doc": "Purpose: Require the transcript to fit inside the given region.\nValue: A switch with no value.\nIf omitted: Use interval overlap.\nConditions: Must be paired with -r.\nExample: Enable with refB:15-30.",
          "taffish:cli": {
            "origin": "local",
            "short": "-R"
          }
        },
        {
          "id": "jmatch",
          "label": "Required splice junction",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 32,
            "prefix": "--jmatch",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Keep transcripts with an intron matching the specified reference and boundaries.\nValue: Reference and one-based inclusive intron start and end, optionally with strand.\nIf omitted: Apply no splice-junction filter.\nConditions: Use the first and last intronic bases; the neighboring exonic endpoints are different.\nExample: refB:19-28",
          "taffish:cli": {
            "origin": "local",
            "long": "--jmatch"
          }
        },
        {
          "id": "multi_exon",
          "label": "Require multiple exons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 33,
            "prefix": "-U"
          },
          "doc": "Purpose: Discard single-exon transcripts.\nValue: A switch with no value.\nIf omitted: Keep single-exon transcripts.\nConditions: Computed from the interpreted exon intervals.\nExample: Enable to retain tx1 in ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-U"
          }
        },
        {
          "id": "coding",
          "label": "Require annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 34,
            "prefix": "-C"
          },
          "doc": "Purpose: Retain records with annotated coding sequence.\nValue: A switch with no value.\nIf omitted: Include coding and noncoding transcripts.\nConditions: Combine with -J when the desired set contains only complete coding transcripts. Selecting --nc too removes both groups.\nExample: Enable to retain tx1.",
          "taffish:cli": {
            "origin": "local",
            "short": "-C"
          }
        },
        {
          "id": "noncoding",
          "label": "Require no annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 35,
            "prefix": "--nc"
          },
          "doc": "Purpose: Retain transcripts with no CDS features.\nValue: A switch with no value.\nIf omitted: Allow transcripts with CDS features.\nConditions: Combining with -C can yield an empty successful result.\nExample: Enable on ann.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--nc"
          }
        },
        {
          "id": "no_pseudo",
          "label": "Remove pseudogene-like records",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 36,
            "prefix": "--no-pseudo"
          },
          "doc": "Purpose: Filter records recognized by the tagged pseudogene tests.\nValue: A switch with no value.\nIf omitted: Keep otherwise eligible records.\nConditions: Inspect retained IDs because recognition depends on feature type and attributes.\nExample: Enable to discard ps1.",
          "taffish:cli": {
            "origin": "local",
            "long": "--no-pseudo"
          }
        },
        {
          "id": "reference",
          "label": "Genomic FASTA",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 37,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Supply the genomic bases matched by annotation reference names.\nValue: A readable multi-FASTA, optionally with a matching adjacent .fai.\nIf omitted: No genome is opened.\nConditions: Use this or the paired-index input for sequence extraction and coding or splice checks. Without an index the native program can create one beside the FASTA or in the working directory.\nExample: reference.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": ".fai",
              "required": false
            }
          ]
        },
        {
          "id": "index",
          "label": "Genomic FASTA index",
          "type": [
            "null",
            "File"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 38,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Open an existing .fa.fai and its matching .fa file.\nValue: An index named NAME.fa.fai staged with NAME.fa.\nIf omitted: No genome is opened through an index path.\nConditions: The staged companion must contain the exact reference bytes used to build the index. For other FASTA suffixes, select the primary FASTA with its optional adjacent index.\nExample: reference.fa.fai",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          },
          "secondaryFiles": [
            {
              "pattern": "^^.fa",
              "required": true
            }
          ]
        },
        {
          "id": "reference_dir",
          "label": "Per-reference FASTA directory",
          "type": [
            "null",
            "Directory"
          ],
          "taffish:inputRole": "input-path",
          "inputBinding": {
            "position": 39,
            "prefix": "-g",
            "valueFrom": "$(tf_word_v1(self.path))"
          },
          "doc": "Purpose: Pass the advertised directory of one FASTA per reference.\nValue: A directory containing files named for the annotation references.\nIf omitted: Do not open a reference directory.\nConditions: The tested release returned an empty span FASTA and failed spliced/CDS extraction on matching directory files. Use a multi-FASTA for sequence-dependent tasks. A table that uses only annotation coordinates succeeds.\nExample: wrapped-refs",
          "taffish:cli": {
            "origin": "local",
            "short": "-g"
          }
        },
        {
          "id": "valid_cds",
          "label": "Filter internal coding stops",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 40,
            "prefix": "-V"
          },
          "doc": "Purpose: Discard annotated CDS records with an in-frame stop.\nValue: A switch with no value.\nIf omitted: Skip internal-stop filtering.\nConditions: Requires a genomic reference. Noncoding transcripts can pass this test unless -C is also selected.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-V"
          }
        },
        {
          "id": "complete_cds",
          "label": "Require complete annotated CDS",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 41,
            "prefix": "-J"
          },
          "doc": "Purpose: Check start, terminal stop and internal stops for annotated coding models.\nValue: A switch with no value.\nIf omitted: Skip completeness filtering.\nConditions: Implies -V and requires a genomic reference. This build can retain noncoding transcripts, so add -C for a coding-only report.\nExample: Enable with -C on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-J"
          }
        },
        {
          "id": "phase",
          "label": "Try other CDS phases",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 42,
            "prefix": "-H"
          },
          "doc": "Purpose: Allow phase adjustment during the in-frame-stop check.\nValue: A switch with no value.\nIf omitted: Use the annotated CDS phase.\nConditions: Takes effect during -V checking or when -J invokes it.\nExample: Enable with -V.",
          "taffish:cli": {
            "origin": "local",
            "short": "-H"
          }
        },
        {
          "id": "both_strands",
          "label": "Check the other strand of a single exon",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 43,
            "prefix": "-B"
          },
          "doc": "Purpose: Consider the opposite strand when checking eligible single-exon coding transcripts.\nValue: A switch with no value.\nIf omitted: Use the annotated strand.\nConditions: Intended with -V and a genomic reference.\nExample: Enable with -V on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-B"
          }
        },
        {
          "id": "splice",
          "label": "Filter noncanonical splice sites",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 44,
            "prefix": "-N"
          },
          "doc": "Purpose: Discard multi-exon records with a disallowed donor/acceptor pair.\nValue: A switch with no value.\nIf omitted: Do not inspect intron boundary bases.\nConditions: Requires a matching genome. Accepted pairs include GT-AG, GC-AG and AT-AC.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-N"
          }
        },
        {
          "id": "cds_attrs",
          "label": "Annotate coding status",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 45,
            "prefix": "-P"
          },
          "doc": "Purpose: Add status attributes describing coding completeness or internal stops.\nValue: A switch with no value.\nIf omitted: Do not add coding-status attributes.\nConditions: Supply reference bases when processing coding records. Inspect attributes such as partialness or InFrameStop in the output GFF3.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "short": "-P"
          }
        },
        {
          "id": "adjust",
          "label": "Adjust annotated stop coordinates",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 46,
            "prefix": "--adj-stop"
          },
          "doc": "Purpose: Allow native stop-coordinate adjustment and coding-status annotation.\nValue: A switch with no value.\nIf omitted: Keep normal annotated stop coordinates.\nConditions: Enables -P. Supply genomic bases and inspect the reported CDS coordinates and attributes.\nExample: Enable on quality.gff3.",
          "taffish:cli": {
            "origin": "local",
            "long": "--adj-stop"
          }
        },
        {
          "id": "out",
          "label": "Annotation or table output",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 47,
            "prefix": "-o",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write annotation, BED, TLF or table data to the chosen destination.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Usually write annotation to stdout. FASTA, junction or coverage requests can suppress that default.\nConditions: Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: converted.gtf",
          "taffish:cli": {
            "origin": "local",
            "short": "-o"
          }
        },
        {
          "id": "junctions",
          "label": "Splice junction report",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 48,
            "prefix": "-j",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write reference, first intronic base, last intronic base, strand and contributing transcript IDs.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip the junction report.\nConditions: This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: junctions.tsv",
          "taffish:cli": {
            "origin": "local",
            "short": "-j"
          }
        },
        {
          "id": "spliced",
          "label": "Spliced transcript FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 49,
            "prefix": "-w",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write exon-joined transcript sequences in transcript orientation.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip spliced FASTA.\nConditions: Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: exons.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-w"
          }
        },
        {
          "id": "span",
          "label": "Genomic transcript-span FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 50,
            "prefix": "-u",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the genomic interval spanning the transcript, including introns.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip whole-span FASTA.\nConditions: Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: span.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-u"
          }
        },
        {
          "id": "cds",
          "label": "Coding FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 51,
            "prefix": "-x",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the spliced coding bases for records with annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip CDS FASTA.\nConditions: Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: cds.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-x"
          }
        },
        {
          "id": "protein",
          "label": "Translated FASTA",
          "type": [
            "null",
            "string"
          ],
          "taffish:inputRole": "output-path",
          "inputBinding": {
            "position": 52,
            "prefix": "-y",
            "valueFrom": "$(tf_word_v1(self))"
          },
          "doc": "Purpose: Write the native translation of annotated CDS.\nValue: A relative output basename or a literal dash to write to stdout.\nIf omitted: Skip protein FASTA.\nConditions: Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.\nExample: protein.fa",
          "taffish:cli": {
            "origin": "local",
            "short": "-y"
          }
        },
        {
          "id": "padding",
          "label": "Flank bases",
          "type": [
            "null",
            "int"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 53,
            "prefix": "--w-add"
          },
          "doc": "Purpose: Extend a spliced transcript or whole-span sequence at both outer boundaries.\nValue: An integer number of additional bases at each end.\nIf omitted: Use no additional flanking bases.\nConditions: Requires an active -w or -u destination. Extension is limited by available reference sequence.\nExample: 2",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-add"
          }
        },
        {
          "id": "no_cds_def",
          "label": "Omit CDS span from transcript headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 54,
            "prefix": "--w-nocds"
          },
          "doc": "Purpose: Suppress the CDS annotation in -w FASTA deflines.\nValue: A switch with no value.\nIf omitted: Allow the CDS interval to appear in the transcript header.\nConditions: Applies to -w.\nExample: Enable with spliced transcript FASTA.",
          "taffish:cli": {
            "origin": "local",
            "long": "--w-nocds"
          }
        },
        {
          "id": "coordinates",
          "label": "Add exon coordinates to FASTA headers",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 55,
            "prefix": "-W"
          },
          "doc": "Purpose: Add exon coordinates projected onto the spliced sequence.\nValue: A switch with no value.\nIf omitted: Use shorter FASTA deflines.\nConditions: Applies to transcript, CDS and protein FASTA outputs where available.\nExample: Enable together with -w or -x.",
          "taffish:cli": {
            "origin": "local",
            "short": "-W"
          }
        },
        {
          "id": "star",
          "label": "Use an asterisk for stop codons",
          "type": [
            "null",
            "boolean"
          ],
          "taffish:inputRole": "value",
          "inputBinding": {
            "position": 56,
            "prefix": "-S"
          },
          "doc": "Purpose: Write an internal stop as * in translated FASTA.\nValue: A switch with no value.\nIf omitted: Use a dot for an internal stop.\nConditions: Applies to -y. A terminal stop can still be trimmed.\nExample: Enable for peptides.fa.",
          "taffish:cli": {
            "origin": "local",
            "short": "-S"
          }
        }
      ],
      "stdout": ".gffread.stdout",
      "outputs": [
        {
          "id": "captured_stdout",
          "label": "Captured standard output",
          "type": "File",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
          "outputBinding": {
            "glob": ".gffread.stdout"
          }
        },
        {
          "id": "captured_stderr",
          "label": "Native or wrapper diagnostics",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
          "type": "File",
          "outputBinding": {
            "glob": ".gffread.stderr"
          }
        },
        {
          "id": "products",
          "label": "Named output files",
          "type": {
            "type": "array",
            "items": "File"
          },
          "doc": "The named annotation, table, FASTA and mapping products in the working directory, and a generated FASTA index if written there. A file may be empty.",
          "outputBinding": {
            "glob": "[!.]*"
          }
        }
      ],
      "taffish:streams": {
        "stdin": {
          "role": "data",
          "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
        },
        "stdout": {
          "role": "data",
          "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection."
        },
        "stderr": {
          "role": "diagnostic",
          "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic."
        }
      },
      "taffish:coverage": {
        "inputs": "complete",
        "outputs": "partial",
        "missingInputs": [],
        "missingOutputs": [
          "Use distinct, non-hidden relative basenames for named results. Manually selected external, nested or hidden destinations require separate retrieval."
        ],
        "basis": "The named tasks cover the fixed release selector and its usable arguments. File contents, external destinations and reference compatibility are runtime conditions."
      },
      "taffish:verification": [
        {
          "kind": "documentation",
          "result": "pass",
          "date": "2026-12-06",
          "scope": [
            "Launcher and release-specific option inventory."
          ],
          "evidence": "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf"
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
            "key": "source",
            "label": "Annotation input",
            "inputs": [
              {
                "input": "stream"
              }
            ]
          },
          {
            "key": "annotation-format",
            "label": "Annotation format",
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ]
          },
          {
            "key": "annotation-content",
            "label": "Annotation content",
            "inputs": [
              {
                "input": "keep_genes"
              },
              {
                "input": "comments"
              },
              {
                "input": "full_attrs"
              },
              {
                "input": "exon_attrs"
              },
              {
                "input": "gather_attrs"
              },
              {
                "input": "attrs"
              },
              {
                "input": "decode"
              },
              {
                "input": "ignore_locus"
              },
              {
                "input": "force_exons"
              },
              {
                "input": "gene_to_exon"
              },
              {
                "input": "adopt"
              },
              {
                "input": "merge_close"
              },
              {
                "input": "ensembl"
              },
              {
                "input": "track"
              },
              {
                "input": "add_description"
              },
              {
                "input": "sizes"
              },
              {
                "input": "rename"
              }
            ]
          },
          {
            "key": "order-and-diagnostics",
            "label": "Order and diagnostics",
            "inputs": [
              {
                "input": "verbose"
              },
              {
                "input": "debug"
              }
            ]
          },
          {
            "key": "transcript-selection",
            "label": "Transcript selection",
            "inputs": [
              {
                "input": "ids"
              },
              {
                "input": "nids"
              },
              {
                "input": "max_intron"
              },
              {
                "input": "min_length"
              },
              {
                "input": "region"
              },
              {
                "input": "within"
              },
              {
                "input": "jmatch"
              },
              {
                "input": "multi_exon"
              },
              {
                "input": "coding"
              },
              {
                "input": "noncoding"
              },
              {
                "input": "no_pseudo"
              }
            ]
          },
          {
            "key": "reference-and-coding-checks",
            "label": "Reference and coding checks",
            "inputs": [
              {
                "input": "reference"
              },
              {
                "input": "index"
              },
              {
                "input": "reference_dir"
              },
              {
                "input": "valid_cds"
              },
              {
                "input": "complete_cds"
              },
              {
                "input": "phase"
              },
              {
                "input": "both_strands"
              },
              {
                "input": "splice"
              },
              {
                "input": "cds_attrs"
              },
              {
                "input": "adjust"
              }
            ]
          },
          {
            "key": "products",
            "label": "Products",
            "inputs": [
              {
                "input": "out"
              },
              {
                "input": "junctions"
              },
              {
                "input": "spliced"
              },
              {
                "input": "span"
              },
              {
                "input": "cds"
              },
              {
                "input": "protein"
              },
              {
                "input": "padding"
              },
              {
                "input": "no_cds_def"
              },
              {
                "input": "coordinates"
              },
              {
                "input": "star"
              }
            ]
          }
        ],
        "rules": [
          {
            "key": "reference-or-index",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "index"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "reference-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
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
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "index-or-reference_dir",
            "severity": "error",
            "assert": {
              "op": "not",
              "arg": {
                "op": "all",
                "args": [
                  {
                    "op": "defined",
                    "ref": {
                      "input": "index"
                    }
                  },
                  {
                    "op": "defined",
                    "ref": {
                      "input": "reference_dir"
                    }
                  }
                ]
              }
            },
            "doc": "Select one representation of the same native -g argument.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "sequence-reference",
            "severity": "error",
            "assert": {
              "op": "any",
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
                    "input": "index"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "reference_dir"
                  }
                }
              ]
            },
            "doc": "Select a matching reference for genomic sequence checks, annotated coding status or FASTA export.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "any",
              "args": [
                {
                  "op": "eq",
                  "ref": {
                    "input": "valid_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "complete_cds"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "splice"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "cds_attrs"
                  },
                  "value": true
                },
                {
                  "op": "eq",
                  "ref": {
                    "input": "adjust"
                  },
                  "value": true
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                }
              ]
            }
          },
          {
            "key": "containment-region",
            "severity": "error",
            "assert": {
              "op": "defined",
              "ref": {
                "input": "region"
              }
            },
            "doc": "Full containment needs a reference interval.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "within"
              },
              "value": true
            }
          },
          {
            "key": "exon-attributes",
            "severity": "error",
            "assert": {
              "op": "eq",
              "ref": {
                "input": "full_attrs"
              },
              "value": true
            },
            "doc": "The native loader requires explicit -F to preserve per-exon attributes.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "eq",
              "ref": {
                "input": "exon_attrs"
              },
              "value": true
            }
          },
          {
            "key": "padding-destination",
            "severity": "error",
            "assert": {
              "op": "any",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                }
              ]
            },
            "doc": "Flanking bases require a spliced or genomic-span FASTA destination.",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "padding"
              }
            }
          }
        ],
        "scenarios": [
          {
            "key": "one-pass",
            "label": "Read a grouped annotation stream",
            "doc": "Redirect a single finite, transcript-grouped annotation and print as records arrive.",
            "kind": "analysis",
            "level": "basic",
            "context": {
              "stdin": "required",
              "doc": "Redirect one complete annotation as finite stdin. Explicitly select BED or TLF when needed."
            },
            "inputs": [
              {
                "input": "gtf"
              },
              {
                "input": "stream"
              },
              {
                "input": "bed"
              },
              {
                "input": "tlf"
              },
              {
                "input": "table"
              },
              {
                "input": "in_bed"
              },
              {
                "input": "in_tlf"
              }
            ],
            "common": [
              {
                "input": "gtf"
              },
              {
                "input": "stream"
              }
            ],
            "suggestions": [],
            "examples": [
              {
                "key": "minimal",
                "doc": "Write GTF from the grouped finite stream.",
                "completeness": "complete",
                "context": {
                  "stdin": {
                    "provided": true,
                    "sourceHint": "single.gff3"
                  }
                },
                "values": [
                  {
                    "ref": {
                      "input": "gtf"
                    },
                    "value": true
                  },
                  {
                    "ref": {
                      "input": "stream"
                    },
                    "value": {
                      "class": "File",
                      "location": "single.gff3"
                    }
                  }
                ]
              }
            ],
            "rules": [
              {
                "key": "select-one-pass",
                "severity": "error",
                "assert": {
                  "op": "defined",
                  "ref": {
                    "input": "stream"
                  }
                },
                "doc": "Supply the inputs for this task. Selecting the task does not fill them in.",
                "evidence": [
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
                  "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
                ]
              }
            ],
            "results": [
              "stdout",
              "diagnostics",
              "named-out",
              "named-junctions",
              "named-spliced",
              "named-span",
              "named-cds",
              "named-protein",
              "reference-index"
            ],
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          }
        ],
        "results": [
          {
            "key": "stdout",
            "label": "Standard output",
            "doc": "The default result is simplified GFF3. Format flags select GTF, BED, TLF or a headerless table. FASTA or -j suppress the usual annotation stream unless -o is explicit. --cov-info reports exonic bases by strand. A single destination named - uses stdout; several stdout destinations can interleave. Empty output is possible for an empty selection.",
            "kind": "stdout",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "diagnostics",
            "label": "Diagnostics and exit status",
            "doc": "Read stderr for native loader warnings, invalid combinations, reference lookup, alternative index placement and verbose counts. Some argument errors return zero with a diagnostic.",
            "kind": "stderr",
            "quantity": "one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ]
          },
          {
            "key": "named-out",
            "label": "Annotation or table output",
            "doc": "Write annotation, BED, TLF or table data to the chosen destination. Set -o explicitly when both records and other products are required. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "out"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "out"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "out"
            }
          },
          {
            "key": "named-junctions",
            "label": "Splice junction report",
            "doc": "Write reference, first intronic base, last intronic base, strand and contributing transcript IDs. This release requires a destination for -j. Selecting it suppresses the usual annotation stdout unless -o is supplied. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "junctions"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "junctions"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "junctions"
            }
          },
          {
            "key": "named-spliced",
            "label": "Spliced transcript FASTA",
            "doc": "Write exon-joined transcript sequences in transcript orientation. Requires a matching reference. Noncoding transcripts can appear in this FASTA. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "spliced"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "spliced"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "spliced"
            }
          },
          {
            "key": "named-span",
            "label": "Genomic transcript-span FASTA",
            "doc": "Write the genomic interval spanning the transcript, including introns. Requires a matching reference. In the negative-strand fixture the native output retained the forward genomic bases. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "span"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "span"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "span"
            }
          },
          {
            "key": "named-cds",
            "label": "Coding FASTA",
            "doc": "Write the spliced coding bases for records with annotated CDS. Requires a matching reference; compare the CDS extent to the spliced transcript coordinates. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "cds"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "cds"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "cds"
            }
          },
          {
            "key": "named-protein",
            "label": "Translated FASTA",
            "doc": "Write the native translation of annotated CDS. Requires reference bases. A terminal stop is trimmed in this release, while an internal stop is represented by a dot or with -S an asterisk. Choose distinct, non-hidden basenames for collecting multiple products in the CWL working directory.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "all",
              "args": [
                {
                  "op": "defined",
                  "ref": {
                    "input": "protein"
                  }
                },
                {
                  "op": "ne",
                  "ref": {
                    "input": "protein"
                  },
                  "value": "-"
                }
              ]
            },
            "pathFrom": {
              "input": "protein"
            }
          },
          {
            "key": "reference-index",
            "label": "Optional generated FASTA index",
            "doc": "Without an adjacent index the native reader can write a .fai in the working directory. Compare it with the FASTA used for that job.",
            "kind": "file",
            "quantity": "zero-or-one",
            "evidence": [
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/package/src/main.taf",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gffread.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/source/upstream/gff_utils.cpp",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-help-01/short-help/stderr",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-01/observations.json",
              "../../../../../../logs/bio/tools/gffread/0.12.9-r1/rev-1/native-extra-01/observations.json"
            ],
            "when": {
              "op": "defined",
              "ref": {
                "input": "reference"
              }
            },
            "output": "products"
          }
        ],
        "coverage": {
          "rules": "partial",
          "scenarios": "complete",
          "bindings": "complete",
          "results": "partial",
          "basis": "The two captured streams and native named outputs are exposed. Hidden or external destinations and indexes written next to input files are outside the collected working-directory results."
        }
      },
      "stderr": ".gffread.stderr",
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
